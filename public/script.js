const countdown = () => {
  // const countDate = new Date("March 02, 2026 18:19:00").getTime()
  const countDate = new Date("December 17, 2026 15:00:00").getTime()
  const now = new Date().getTime()
  const gap = countDate - now

  if (gap <= 0) {
    document.body.classList.add("system-failure")
    document.getElementById("countdown").innerText = "00:00:00:00:00"
    return
  }

  const second = 1000, minute = second * 60, hour = minute * 60, day = hour * 24
  const month = day * 30.4375

  const mo = Math.floor(gap / month)
  const d = Math.floor((gap % month) / day)
  const h = Math.floor((gap % day) / hour)
  const m = Math.floor((gap % hour) / minute)
  const s = Math.floor((gap % minute) / second)

  document.getElementById("countdown").innerText =
    `${mo.toString().padStart(2, '0')}M:${d.toString().padStart(2, '0')}D:${h.toString().padStart(2, '0')}H:${m.toString().padStart(2, '0')}M:${s.toString().padStart(2, '0')}S`
};

countdown()

setInterval(countdown, 1000)
