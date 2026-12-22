---
value: false
status: lean
lean: TopologyByExample.UltrafilterAttachment.uniform_not_abelianHomeomorphismGroup
---
Let $S\subseteq D$ be the summand [discrete double power set of the reals](../discrete-supercontinuum/index.md).
It is clopen in $D$, discrete, uncountable, and all of its points are marked. For a permutation $\sigma$ of $S$ let
$\Phi_\sigma\colon X\to X$ be $\sigma$ on $S$ and the identity on the rest of $X$. It is a bijection, with
$\Phi_\sigma^{-1}=\Phi_{\sigma^{-1}}$ and $\Phi_\sigma\Phi_\tau=\Phi_{\sigma\tau}$. It is continuous. Indeed, let
$U\subseteq X$ be open. Then $\Phi_\sigma^{-1}(U)\cap D$ is the preimage of $U\cap D$ under a homeomorphism of $D$
(a permutation of a clopen discrete summand, extended by the identity), hence open in $D$. Moreover $\Phi_\sigma$
preserves $A\cup K$ and fixes $A$ pointwise, so if $\Phi_\sigma^{-1}(U)$ meets $A\cup K$ then so does $U$,
and $\Phi_\sigma^{-1}(U)\cap A=U\cap A\in\mathcal F$. The same argument applied to $\sigma^{-1}$ shows that
$\Phi_\sigma$ is a homeomorphism of $X$.

Choose distinct $s,t,u\in S$, and let $\sigma=(s\ t)$ and $\tau=(t\ u)$. Then
$\Phi_\tau\Phi_\sigma(s)=\Phi_\tau(t)=u$, whereas $\Phi_\sigma\Phi_\tau(s)=\Phi_\sigma(s)=t$. So $\Phi_\sigma$ and
$\Phi_\tau$ do not commute. $\blacksquare$
