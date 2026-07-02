import React from 'react'
import './Contact.css'

function Contact() {
  return (
    <section className="contact" id="contact">
      <div className="contact-content">
        <h2>LET'S<br/>CONNECT</h2>
        <p>有项目想法？或者只是想打个招呼？<br/>我很乐意听到你的声音。</p>
        
        <div className="contact-info">
          <div className="contact-item">
            <h4>EMAIL</h4>
            <p>a1840207379@163.com</p>
          </div>
          <div className="contact-item">
            <h4>PHONE</h4>
            <p>13831294762</p>
          </div>
          <div className="contact-item">
            <h4>LOCATION</h4>
            <p>Shijiazhuang, Hebei</p>
          </div>
        </div>

          <a href="mailto:a1840207379@163.com" className="btn" style={{marginTop: '80px'}}>
          联系我
        </a>
      </div>
    </section>
  )
}

export default Contact
