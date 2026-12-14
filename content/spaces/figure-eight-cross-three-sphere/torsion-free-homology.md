---
value: true
status: lean
lean: TopologyByExample.GraphProducts.ThreeSphere.homology
---
Write $G$ for the figure-eight, $H_n$ for integral singular homology, and
$\pi\colon S^k \times G \to G$ for the projection. Let $E_{k,n}$ be the kernel of
$\pi_*\colon H_n(S^k\times G)\to H_n(G)$. For a point $e \in S^k$, the map
$x\mapsto(e,x)$ is a section of $\pi$, so $\pi_*$ is split surjective and
$$H_n(S^k\times G)\cong H_n(G)\oplus E_{k,n}.$$
We show that $E_{k,n}\cong H_{n-k}(G)$ for $k \ge 1$, where $H_m(G)=0$ for $m<0$.
Then both summands are [torsion-free](../figure-eight/torsion-free-homology.md) for
$k=3$, and $G\times S^3$ is homeomorphic to $S^3\times G$.

*The case $k=0$.* $S^0\times G$ is the disjoint union of two copies of $G$, so
$H_n(S^0\times G)\cong H_n(G)\oplus H_n(G)$ with $\pi_*(a,b)=a+b$, and
$E_{0,n}=\{(a,-a)\}\cong H_n(G)$.

*Degree $0$.* $S^{k+1}\times G$ is path-connected, so $\pi_*$ is an isomorphism on
$H_0$ and $E_{k+1,0}=0$.

*From $k$ to $k+1$ in degree $n+1$.* Let $A$ and $B$ be the complements in
$S^{k+1}$ of the two poles. Each of $A \times G$ and $B \times G$ deformation retracts
onto a slice $\{e\}\times G$, so $\pi$ induces isomorphisms
$H_*(A\times G)\cong H_*(G)\cong H_*(B\times G)$, and $(A\cap B)\times G$
deformation retracts onto $S^k\times G$, the equator times $G$. With these
identifications the Mayer–Vietoris sequence of the open cover
$\{A\times G, B\times G\}$ reads
$$H_{n+1}(S^k\times G)\xrightarrow{\Phi}H_{n+1}(G)^2\xrightarrow{\Psi}H_{n+1}(S^{k+1}\times G)\xrightarrow{\partial}H_n(S^k\times G)\xrightarrow{\Phi}H_n(G)^2,$$
where $\Phi(x)=(\pi_*x,-\pi_*x)$ and $\Psi(a,b)=\iota_A(a)+\iota_B(b)$, with
$\iota_A$, $\iota_B$ induced by the inclusions; both satisfy $\pi_*\iota_A=\pi_*\iota_B=\mathrm{id}$.
Since $\pi_*$ is surjective, the image of $\Phi$ is $\{(a,-a)\}$, which is the kernel
of $\Psi$. Hence $\Psi(a,b)=\Psi(a+b,0)$, so the image of $\Psi$ is
$\iota_A(H_{n+1}(G))$, a complement of $E_{k+1,n+1}$ in $H_{n+1}(S^{k+1}\times G)$
because $\pi_*\iota_A=\mathrm{id}$. Since $\partial$ vanishes exactly on the image of
$\Psi$, it maps $E_{k+1,n+1}$ injectively onto its image, which is the kernel of
$\Phi$ in degree $n$, that is, $E_{k,n}$. So $E_{k+1,n+1}\cong E_{k,n}$.

By induction, $E_{k,n}\cong E_{0,n-k}\cong H_{n-k}(G)$ if $n\ge k$, and
$E_{k,n}\cong E_{k-n,0}=0$ if $n<k$. $\blacksquare$
