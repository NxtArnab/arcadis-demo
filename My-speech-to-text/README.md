# AI Speech-to-Text Application

A simple, single-file HTML application for AI-powered speech-to-text transcription.

## ✨ Features

- 🎤 Record audio directly in your browser
- 🤖 AI-powered transcription using Groq's Whisper
- ✨ Smart text cleanup (removes filler words, adds punctuation)
- 🎨 4 cleanup styles: Formal, Casual, Funny, Custom
- 💾 Settings saved permanently in your browser
- ⌨️ Keyboard shortcut (Space by default)
- 📋 Copy, download, and clear functions

## 🚀 Quick Start

1. **Double-click `speech-to-text.html`** to open it
2. **Get a free API key** from https://console.groq.com
3. **Click ⚙️ Settings** → Paste your API key → Click Save
4. **Click "Allow"** when browser asks for microphone (you'll need to click this each time you open the file)
5. **Press Space** or click the button to start recording!

## 💾 API Key Storage

Your API key and all settings are saved in your browser's localStorage and will persist:
- ✅ After closing the browser
- ✅ After restarting your computer
- ✅ Between sessions

**Note:** Settings are tied to the browser and file location. If you move the HTML file to a different folder or use a different browser, you'll need to re-enter your settings.

## 🎯 How to Use

### Recording
1. Click **🎤 Start Recording** or press **Space**
2. Speak clearly into your microphone
3. Click **⏹️ Stop Recording** or press **Space** again
4. Wait for AI to transcribe and clean up your text!

### Cleanup Styles
After transcription, click any style to reprocess:
- **Formal** - Professional business text
- **Casual** - Conversational natural tone
- **Funny** - Adds humor while keeping the message
- **Custom** - Your own custom prompt

### Quick Actions
- **📋 Copy** - Copy text to clipboard
- **💾 Download** - Save as .txt file
- **🗑️ Clear** - Clear current text
- **⚙️ Settings** - Configure API key and prompts

## ⚙️ Settings

### API Key
Required for transcription. Get one free at https://console.groq.com

### Recording Hotkey
Choose which key starts/stops recording:
- Space (default)
- R
- T
- Enter

### Custom Prompts
Edit how each cleanup style processes your text!

## 🔒 Privacy

- API key stored only in your browser
- Audio sent to Groq API for processing
- No data stored on any servers
- Everything runs locally in your browser

## ⚠️ Microphone Permission

Since this runs as a local file, your browser will ask for microphone permission each time you open it. This is a browser security feature.

**You'll need to click "Allow" each time** - this is normal and expected for local HTML files.

## 🐛 Troubleshooting

### "Please set your Groq API key"
- Click ⚙️ Settings
- Paste your API key from https://console.groq.com
- Click Save

### Settings not saving
- Make sure you click the "💾 Save Settings" button
- Check your browser allows localStorage
- Try opening browser console (F12) to see any errors

### "No speech detected"
- Check your microphone is working
- Speak louder or closer to the mic
- Try recording again

### "Groq API Error"
- Verify your API key is correct
- Check internet connection
- Ensure you haven't exceeded free tier limits

## 💡 Tips

- Speak clearly and at a normal pace
- Record in a quiet environment
- Keep recordings under 5 minutes
- Try different cleanup styles to see which you prefer!

## 🎨 Customization

Want to customize? The HTML file contains everything:
- Edit CSS in the `<style>` section
- Modify JavaScript for functionality
- Change prompts in Settings

## 📊 What Gets Saved

✅ **Saved permanently:**
- Your API key
- Recording hotkey preference
- Default cleanup style
- All custom prompts

❌ **Not saved:**
- Your transcribed text (clear it or download it!)
- Recording audio

## 🆘 Support

Having issues?
1. Check this README
2. Open browser console (F12) for error messages
3. Verify API key is correct
4. Try in a different browser

---

**Enjoy your speech-to-text tool!** 🎤✨
