---
name: The motions
order: 1
status: lean
lean: TopologyByExample.AlmostDisjointMotion.motions_properties
---
## Statement

1. Let $n\in\mathbb N$, let $H$ be a subgroup of $G_n\cap\ker\rho_0$, and let $S\subseteq X$ be finite. There is a point $y\in X\setminus S$ such that
   $H=\{g\in G_n:gy=y\}$.
2. Let $S\subseteq X$ be finite, $a,b\in X\setminus S$ and $n\in\mathbb N$. There is $t\in G$ with $\rho_n(t)=1$ and $ta=b$ that fixes all points of $S$.
3. Suppose $X_0=\{0,1\}$. Let $S\subseteq X$ be finite and $n\in\mathbb N$. There is $s\in G$ with $s\ne1$, $s^2=1$ and $\rho_n(s)=1$ that commutes with all elements of $G_n$ and fixes all points of $S$.
4. If $X_0=\{0\}$ or $G=\ker\rho_0$, then $\rho_0(g)=1$ for all $g\in G$.
5. If $X_0=\{0,1\}$ and $G=\Gamma$, then some element of $G_0$ has no fixed point in $X$.

## Proof

Assertion 4 holds since $\Gamma_0$ is trivial in the first case, and by definition in the second. For $m\ge n$ and $g\in\Gamma_m$ the element $\rho_n(g)$ is obtained by taking first components. If $\rho_n(g)=1$, then $\rho_0(g)=\rho_0(\rho_n(g))=1$. So the elements $t$ and $s$
in 2 and 3 belong to $\ker\rho_0$ automatically, and it suffices to prove 1–3 for $G=\Gamma$.

*Assertion 1.* Choose $N\ge n$ with $S\subseteq X_N$. Regard $H$ as a subset of $\Gamma_{N+1}$ and let $y=(H,0)\in X_{N+1}\setminus X_N$. For $g\in\Gamma_n$ we have
$gy=(gH,g_0(0))$ with $g_0=\rho_0(g)$. If $gy=y$, then $gH=H$ and $g\in H$. Conversely, if $g\in H$, then $gH=H$ and $g_0=1$, so $gy=y$.

*Assertion 2.* Choose $N\ge n$ such that $X_N$ contains $S$, $a$ and $b$. Let $t=(1,\tau)\in\Gamma_{N+1}$, where $\tau$ exchanges $a$ and $b$ and fixes the other points of
$X_N$. Then $\rho_N(t)=1$, and so $\rho_n(t)=1$.

*Assertion 5.* Suppose $X_0=\{0,1\}$, and let $f\in\Gamma_0$ be the transposition. We show by induction that it has no fixed point in $X_n$. This is clear for $n=0$. The element $f$ acts on
the points of $X_n\subseteq X_{n+1}$ as before, and it maps $(A,b)$ to $(fA,f(b))$ with $f(b)\ne b$.

*Assertion 3.* Suppose $X_0=\{0,1\}$. We first find two different points $a,b\notin S$ such that the set $\{a,b\}$ is mapped to itself by all elements of $\Gamma_n$. Let $H=\Gamma_n\cap\ker\rho_0$ and let $f$ be as
above. By 1 there is $a\notin S\cup f^{-1}(S)$ with $H=\{g\in\Gamma_n:ga=a\}$. Let $b=fa$. Then $b\notin S$ and $b\ne a$. If $g\in\Gamma_n\setminus H$, then
$\rho_0(g)=f$ and $f^{-1}g\in H$, so $ga=b$. Hence $\{a,b\}$ is the orbit of $a$ under $\Gamma_n$.

Choose $N\ge n$ such that $X_N$ contains $S$, $a$ and $b$, and let $s=(1,\tau)\in\Gamma_{N+1}$, where $\tau$ is the transposition of $a$ and $b$. Then $s\ne1$, $s^2=1$, $\rho_n(s)=1$, and $s$ fixes the
points of $S$. An element $g\in\Gamma_n$ corresponds to $(g,\sigma_g)\in\Gamma_{N+1}$, where $\sigma_g$ is its action on $X_N$. Since $\sigma_g$ maps $\{a,b\}$ to itself, it commutes with $\tau$. So $g$
commutes with $s$. $\blacksquare$
