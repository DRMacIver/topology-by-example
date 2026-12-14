---
value: true
status: lean
lean: instance
---
## Proof

For an ultrafilter $w$ on the letters, write $I(w)$ for the set of its images under maps from the letters to $A$. Let $h$ be a self-homeomorphism and $x$ a list. For a letter $d$, let $p(d)$ be the letter $e$ such that $h(d :: x)$ extends $e :: h(x)$, and an arbitrary letter if there is none. We show that the image of $u_x$ under $p$ is $u_{h(x)}$. Let $E \in u_{h(x)}$. The set $W$ consisting of $h(x)$ and all lists extending some $e :: h(x)$ with $e \in E$ is open: it contains $u_{h(x)}$-almost all children of $h(x)$, and all children of its other members. So $h^{-1}(W)$ is an open set containing $x$, and $u_x$-almost every letter $d$ has $h(d :: x) \in W$. Since $h$ is injective, $h(d :: x) \ne h(x)$, so $p(d) \in E$ for $u_x$-almost every $d$. Thus the image of $u_x$ under $p$ contains, and so equals, the ultrafilter $u_{h(x)}$.

Hence every image of $u_{h(x)}$ under a map $g$ is the image of $u_x$ under $g \circ p$, and $I(u_{h(x)}) \subseteq I(u_x)$. Applying the same to $h^{-1}$ at the list $h(x)$ gives $I(u_x) \subseteq I(u_{h(x)})$. Distinct lists have distinct sets of images, so $h(x) = x$. $\blacksquare$
