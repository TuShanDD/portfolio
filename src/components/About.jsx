import React from 'react'
import './About.css'

function About() {
  return (
    <section className="about" id="about">
      <div className="container">
        <div className="about-content">
          {/* Left Side - Image */}
          <div className="about-image">
            <img src="/profile.jpg" alt="王铂瑄" className="about-photo" />
          </div>

          {/* Right Side - Text */}
          <div className="about-text">
            <h2>ABOUT<br/>ME</h2>
            <p>
              我是王铂瑄，一名热衷于视觉设计的创作者。毕业于石家庄职业技术学院广告艺术设计专业，
              在校期间，我的毕业设计《隆兴寺文创产品系列设计》获得优秀毕业设计奖并在学校展出。
            </p>
            <p>
              我擅长运用 AI、PS、PR、剪影等设计软件，对 AI 工具亦有涉猎。
              学习能力强，能够快速掌握新技术并应用于实际项目中。
            </p>

            {/* Contact Info */}
            <div className="about-contact">
              <div className="contact-item">
                <h4>EMAIL</h4>
                <p>a1840207379@163.com</p>
              </div>
              <div className="contact-item">
                <h4>LOCATION</h4>
                <p>Shijiazhuang, Hebei</p>
              </div>
            </div>

            {/* Stats */}
            <div className="about-stats">
              <div className="stat-item">
                <div className="stat-number">优秀毕业设计</div>
                <div className="stat-label">隆兴寺文创系列</div>
              </div>
              <div className="stat-item">
                <div className="stat-number">广告艺术</div>
                <div className="stat-label">设计专业</div>
              </div>
              <div className="stat-item">
                <div className="stat-number">AI+PS+PR</div>
                <div className="stat-label">设计工具</div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>
  )
}

export default About
