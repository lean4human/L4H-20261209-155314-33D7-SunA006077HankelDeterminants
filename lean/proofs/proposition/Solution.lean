-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.Hankel.SunA006077Result

open D5.S3.Combinatorics.Hankel.SunA006077 (claim result W w)

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, claim, sunA006077Hankel, W, sunA006077Moment, w]
    using result
