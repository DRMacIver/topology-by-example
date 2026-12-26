---
value: false
status: lean
lean: TopologyByExample.LeftRayTwoToC.not_nontrivial_point_stabilizers
---
Every self-homeomorphism $e$ is order-preserving: for $a \le b$, the preimage $e^{-1}([0, e(b)])$ is a lower set containing $b$, so $e(a) \le e(b)$. By transfinite induction on the well-ordered carrier, $e(x) = x$ for every $x$: if $e(x) > x$, then $e^{-1}(x) \le x$ (else applying $e$ gives $x > e(x)$), so $e^{-1}(x) < x$ and the inductive hypothesis gives $x = e(e^{-1}(x)) = e^{-1}(x)$, a contradiction; if $e(x) < x$, the inductive hypothesis gives $e(e(x)) = e(x)$, contradicting injectivity of $e$. Thus the only self-homeomorphism is the identity. Since the space is nonempty, no point has a nontrivial stabilizer. $\blacksquare$
