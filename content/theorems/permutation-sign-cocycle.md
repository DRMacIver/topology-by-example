---
name: A sign cocycle for permuted coordinates
kind: general
concerns:
  properties: [torsion-free-homology]
status: lean
lean: TopologyByExample.SignedLattice.sign_cocycle
---
## Statement

Let $I$ be a finite linearly ordered set and let a group $G$ act
by permutations $\sigma_g$ of $I$. On vectors use
$(\sigma u)_{\sigma i}=u_i$. Suppose $v\colon G\to\mathbb F_2^I$
satisfies $v(gh)=v(g)+\sigma_gv(h)$.

Define two functions with values in $\mathbb F_2$ by
$$
 B(u,w)=\sum_{i<j}u_iw_j,\qquad
 Q_\sigma(u)=\sum_{\substack{i<j\\\sigma i>\sigma j}}u_iu_j.
$$
Then
$$
 c(g,h)=B(v(g),\sigma_gv(h))+Q_{\sigma_g}(v(h))
$$
satisfies the *two-cocycle identity*
$c(g,h)+c(gh,k)=c(g,hk)+c(h,k)$ for all $g,h,k\in G$.

## Proof

A pair changes order under $\sigma\tau$ precisely when it changes
order in exactly one of the two successive permutations. Hence
$$
Q_{\sigma\tau}(u)=Q_\tau(u)+Q_\sigma(\tau u).
$$
Also,
$$
B(\sigma u,\sigma w)+Q_\sigma(u)+Q_\sigma(w)
 = B(u,w)+Q_\sigma(u+w).
$$
Indeed, the two $B$ terms differ only at pairs $i<j$ reversed by
$\sigma$. For each such pair the change is
$u_iw_j+u_jw_i$, exactly the cross terms in $Q_\sigma(u+w)$.

Put $u=v(g)$, $w=v(h)$, $z=v(k)$, $\sigma=\sigma_g$ and
$\tau=\sigma_h$. Expand the two sides of the cocycle identity
using bilinearity and the first formula. After cancelling
$B(u,\sigma w)$, $B(u,\sigma\tau z)$ and $Q_\tau(z)$, the desired
equality is
$$
B(\sigma w,\sigma\tau z)+Q_\sigma(w)+Q_\sigma(\tau z)
 = B(w,\tau z)+Q_\sigma(w+\tau z).
$$
This is the second formula. $\blacksquare$
