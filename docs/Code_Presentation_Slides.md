# Code Presentation Slides
*Use these slides if you need to explain the code during your presentation. They are designed to be beginner-friendly.*

---

## Slide 1: How We Predict Network Traffic (The Core Logic)
**Title:** The Brain of the System: Making Predictions

```python
# Load our trained Machine Learning Model
model = joblib.load("models/best_model.joblib")

def predict(input_data):
    # Step 1: Preprocess the raw network data
    # (Turn words like "tcp" into numbers so the model can understand)
    X = preprocess(input_data)
    
    # Step 2: Make the prediction (0 = Normal, 1 = Attack)
    prediction = model.predict(X)[0]
    
    # Step 3: Get the confidence score (e.g., 95% sure it's an attack)
    confidence = max(model.predict_proba(X)[0]) * 100
    
    return prediction, confidence
```
**Speaking Notes:**
> "Here is the core logic of our system. First, we load our pre-trained Machine Learning model. When new network data comes in, we preprocess it by converting text like 'TCP' into numbers. Then, the model makes a prediction—either 0 for Normal or 1 for Attack—and also tells us how confident it is."

---

## Slide 2: Capturing Live Packets
**Title:** Real-time Network Monitoring

```python
# Import Scapy - our packet sniffing tool
from scapy.all import sniff

# Start capturing packets from the network interface (e.g., Wi-Fi)
# count=1 means we capture one packet at a time
captured_packets = sniff(iface="Wi-Fi", count=1)

for packet in captured_packets:
    # Convert the raw packet into ML features
    features = packet_to_features(packet)
    
    # Send the features to our ML Model to get a prediction
    is_attack, confidence = predict(features)
    
    if is_attack == 1:
        print("🚨 ATTACK DETECTED!")
    else:
        print("✅ NORMAL TRAFFIC")
```
**Speaking Notes:**
> "This is how we capture live traffic. We use a powerful library called Scapy. We 'sniff' the network interface for packets. Once we catch a packet, we extract its features (like IP address and ports) and feed it into our ML model. If the model detects an attack, we trigger an alert instantly."

---

## Slide 3: Cross-Platform Interface Detection
**Title:** Making it Work on Windows & Linux

```python
def get_network_interfaces():
    # If Scapy isn't installed, return default Windows interfaces
    if not SCAPY_AVAILABLE:
        return ["Wi-Fi", "Ethernet"]
        
    try:
        # Scapy's built-in tool to detect all available network cards
        # This works automatically on both Windows and Linux!
        from scapy.all import get_if_list
        interfaces = get_if_list()
        
        return interfaces
    except Exception:
        # Safe fallback in case of errors
        return ["Wi-Fi", "Ethernet"]
```
**Speaking Notes:**
> "To make our system user-friendly and cross-platform, we dynamically detect the available network interfaces (like Wi-Fi or Ethernet). This code ensures the app runs smoothly on any operating system, including Windows, without requiring complex manual configuration."

---

## Slide 4: Building the User Interface
**Title:** The Streamlit Dashboard

```python
# Create a beautiful, interactive web interface using Streamlit
import streamlit as st

# Setup the page design
st.set_page_config(page_title="NIDS | Network Intrusion Detection")

# Display the main metrics on the dashboard
col1, col2 = st.columns(2)
with col1: 
    st.metric("Model Used", "Random Forest")
with col2: 
    st.metric("Accuracy", "79.2%")

# Create a button to start live capture
if st.button("🔴 Start Capture"):
    st.success("Monitoring active! Capturing live packets...")
```
**Speaking Notes:**
> "Finally, we built our dashboard using Streamlit. With just a few lines of Python, we created a professional, dark-themed UI that displays our model metrics and provides simple buttons for the user to start live packet capture."

---

## 🎯 Tips for the Presenter:
- Don't read the code line-by-line during the presentation.
- Focus on the **comments** and the **high-level logic**.
- Emphasize that the code is **modular** (split into clean functions) and **cross-platform** (works on Windows).
