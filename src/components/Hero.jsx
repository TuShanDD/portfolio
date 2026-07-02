import React, { useEffect, useRef } from 'react';
import Hls from 'hls.js';
import './Hero.css';

function Hero() {
  const videoRef = useRef(null);

  useEffect(() => {
    const video = videoRef.current;
    if (!video) return;

    const videoSrc = 'https://stream.mux.com/kimF2ha9zLrX64H00UgLGPflCzNtl1T0215MlAmeOztv8.m3u8';

    if (video.canPlayType('application/vnd.apple.mpegurl')) {
      video.src = videoSrc;
    } else if (Hls.isSupported()) {
      const hls = new Hls();
      hls.loadSource(videoSrc);
      hls.attachMedia(video);
    }
  }, []);

  return (
    <section className="hero">
      {/* 视频背景 */}
      <div className="hero-video-bg">
        <video
          ref={videoRef}
          autoPlay
          muted
          loop
          playsInline
          className="hero-video"
        />
      </div>

      {/* 顶部导航 */}
      <nav className="hero-nav">
        <div className="nav-logo">TUSHANDD</div>
        <ul className="nav-links">
          <li><a href="#about">关于</a></li>
          <li><a href="#projects">项目</a></li>
          <li><a href="#skills">技能</a></li>
          <li><a href="#contact">联系</a></li>
        </ul>
      </nav>

      {/* 中央内容 */}
      <div className="hero-content">
        <p className="hero-tagline">视觉设计 · 品牌创意 · 广告艺术</p>
        <h1 className="hero-title">
          用设计讲述故事<br />
          让创意点亮品牌
        </h1>
        <p className="hero-subtitle">广告艺术设计 · 优秀毕业设计奖获得者</p>
        <a href="#projects" className="hero-btn">
          查看我的作品
        </a>
        <p className="hero-scroll-hint">
          <span className="scroll-arrow">▶</span> 浏览作品集
        </p>
      </div>
    </section>
  );
}

export default Hero;
