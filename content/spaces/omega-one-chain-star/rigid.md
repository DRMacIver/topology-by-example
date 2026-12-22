---
value: true
status: lean
lean: TopologyByExample.OrdinalChainStar.rigid
---
## Proof

Let $h$ be a self-homeomorphism. Since $x\le y$ holds exactly when every open set containing $x$ contains $y$, the map $h$ is an automorphism of the partial order.

*The apex is fixed.* The points below $(\alpha,\beta)$ all have the form $(\alpha,\gamma)$, so they are pairwise comparable, whereas $(0,0)$ and $(1,0)$ are incomparable points below $r$. Hence $h(r)=r$.

*Copies go to copies.* Fix $\alpha<\omega_1$. No point $(\alpha,\beta)$ is sent to $r$, and $h(\alpha,0)\le h(\alpha,\beta)$, so all the points $h(\alpha,\beta)$ with $\beta\le\alpha$ lie in one copy.

*Second coordinates are preserved.* We show by transfinite induction on $\beta$ that every self-homeomorphism $h$ sends each point $(\alpha,\beta)$ to a point with second coordinate $\beta$. Assume this for all smaller ordinals, and let $h(\alpha,\beta)=(\alpha',\gamma)$. If $\gamma<\beta$, then $h(\alpha,\gamma)$ lies in the copy belonging to $\alpha'$ and has second coordinate $\gamma$, so it equals $h(\alpha,\beta)$, contradicting injectivity. So $\gamma\ge\beta$, and the same argument applies to $h^{-1}$. Now $(\alpha',\beta)\le(\alpha',\gamma)$ gives $h^{-1}(\alpha',\beta)\le(\alpha,\beta)$, while the second coordinate of $h^{-1}(\alpha',\beta)$ is at least $\beta$. Therefore $h^{-1}(\alpha',\beta)=(\alpha,\beta)$ and $\gamma=\beta$.

*Every copy is fixed.* Let $h(\alpha,\alpha)=(\alpha',\alpha)$, so that $\alpha\le\alpha'$. The map $h^{-1}$ sends $(\alpha',\alpha')$ to a point with second coordinate $\alpha'$ in the copy belonging to $\alpha$, so $\alpha'\le\alpha$. Thus $\alpha'=\alpha$, and $h$ is the identity. $\blacksquare$
