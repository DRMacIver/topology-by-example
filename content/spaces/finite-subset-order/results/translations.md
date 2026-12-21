---
name: Homeomorphisms are translations
order: 1
status: lean
lean: TopologyByExample.FiniteSubsetOrder.Point.eq_translate
---
## Statement

Every automorphism of the ordered set $X=G\times\{0,1,2,3\}$ has the form
$(x,a)\mapsto(g+x,a)$ for some $g\in G$.

## Proof

Let $\varphi$ be an automorphism. The point $(x,a)$ is the top of the chain
$(x,0)<\dots<(x,a)$, and levels increase strictly along chains. So $\varphi$ cannot lower
levels. The same holds for its inverse, and $\varphi$ preserves levels. Consecutive levels are
related only by equality in $G$, so there is one permutation $\sigma$ of $G$ with
$\varphi(x,a)=(\sigma(x),a)$ for all $x$ and $a$. Comparing levels $0$ and $2$, then $1$ and
$3$, then $0$ and $3$ gives
$$
x+y\in Q\iff\sigma(x)+\sigma(y)\in Q\qquad(Q=L,R,P).
$$
Replace $\sigma$ by $x\mapsto\sigma(\varnothing)+\sigma(x)$. This keeps the three equivalences,
and now $\sigma(\varnothing)=\varnothing$. We show that $\sigma$ is the identity.

*Claim 1: $\sigma$ is induced by a permutation of the elements.* Taking $y=\varnothing$ shows
that $\sigma$ permutes $L$ and permutes $R$, so $\sigma(\{u\})=\{\pi(u)\}$ for a permutation
$\pi$ preserving left and right elements. We show that $\sigma(x)=\pi[x]$ by induction on
$|x|$. This holds for $|x|\le1$. Let $|x|\ge2$, let $u\ne v$ belong to $x$, and put $w=x\setminus\{u,v\}$. The set $\sigma(x)$ differs by
one element from each of $\sigma(w\cup\{u\})=\pi[w]\cup\{\pi(u)\}$ and
$\sigma(w\cup\{v\})=\pi[w]\cup\{\pi(v)\}$. Only $\pi[w]$ and $\pi[x]$ have this property.
Since $\sigma$ is injective and $\sigma(w)=\pi[w]$, we get $\sigma(x)=\pi[x]$.

*Claim 2: $\pi$ is the identity.* Write $\pi(i^-)=\alpha(i)^-$ and $\pi(j^+)=\beta(j)^+$. The
equivalence for $P$ says that $i\le j$ if and only if $\alpha(i)\le\beta(j)$. Now $i\le i'$
holds exactly when every $j\ge i'$ satisfies $j\ge i$. As $\beta$ is surjective, it follows
that $i\le i'$ if and only if $\alpha(i)\le\alpha(i')$. A well-ordered set has no automorphism
other than the identity, so $\alpha(i)=i$ for all $i$. Then $i\le j$ if and only if
$i\le\beta(j)$ for every $i$, which gives $\beta(j)=j$. $\blacksquare$
