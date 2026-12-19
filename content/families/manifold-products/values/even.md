---
property: euler-characteristic-zero
value: false
when: [even]
status: lean
lean: TopologyByExample.ManifoldProducts.euler
lean_proof: "fun h ↦ h_even ((TopologyByExample.ManifoldProducts.euler m odd).mp h)"
---
We show that $\chi(M(P))=2\chi(|P|)$ and that every $|P|$
used here has Euler characteristic one.

*Counting pairs.* For a nonempty finite set $A$ put
$\epsilon(A)=(-1)^{\#A-1}$. Its sum over the nonempty subsets of
any nonempty finite set is one by the binomial theorem. In the
[order defining $M(P)$](../index.md) the contribution of all chains
ending at $(A,B)$ to the Euler characteristic is
$\epsilon(A)\epsilon(B)$. Indeed the sums of the contributions
over all pairs below or equal to a given pair must be one, since
that part of the order is a cone with the given pair as apex.
These equations determine the contributions inductively. The stated
formula satisfies them, since every choice of a nonempty subset
of $A$ and a nonempty subset of $B$ gives a pair below $(A,B)$.

*The dual constraint.* First sum over all nonempty faces $A$ of $K$
and all nonempty $B\subseteq V\setminus A$. Every such complement
is nonempty, so summing over $B$ gives $\chi(|P|)$ in total.
We must remove the terms for which $F=V\setminus B$ is a face of
$K$. For each nonempty face $F$, these terms have $B=V\setminus F$
and range over all nonempty $A\subseteq F$. Their sum is
$\epsilon(V\setminus F)=-\epsilon(F)$ because $N$ is odd.
Consequently
$$
\chi(M(P))=\chi(|P|)-(-\chi(|P|))=2\chi(|P|).
$$

*The factors.* The three [acyclic complexes](connected.md) $|I|$,
$|W|$ and $|H|$ have Euler characteristic one. The circle and
sphere in $|C|$ meet in one vertex, giving $0+2-1=1$.
The [projective plane $R$](../../../spaces/real-projective-plane/cw-complex.md)
has Euler characteristic $1-1+1=1$, so its suspension $|D|$ has
Euler characteristic $1+1-1=1$ by the two cones. Euler characteristic
is multiplicative for the [finite product cell structures](cw.md),
since the cell dimensions add. Thus $|C\times I|$ also has Euler
characteristic one, and $\chi(Y)$ is two or four.
Here $d=2$, giving $\chi(S^d\times Y)=2\chi(Y)\ne0$.
$\blacksquare$
