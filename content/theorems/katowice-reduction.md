---
name: Reduction of the Katowice problem to the first two infinite cardinals
kind: general
concerns:
  operators: [discrete-remainder]
  spaces: [stone-cech-remainder, omega-one-remainder]
status: lean
lean: TopologyByExample.DiscreteRemainder.modFin_reduction
references:
- source: rodrigues-katowice
  locator: Accompanying proof, the cardinal reduction
---
## Statement

Write $\mathcal B(X)=\mathcal P(X)/\mathrm{Fin}$, ordered by
$[A]\le[B]$ when $A\setminus B$ is finite. Equality means finite
symmetric difference. If $X,Y$ are infinite sets of different sizes
and $\mathcal B(X)$ and $\mathcal B(Y)$ are order isomorphic,
then $\mathcal B(\mathbb N)$ and $\mathcal B(\omega_1)$ are order
isomorphic, where $\omega_1$ is the first uncountable ordinal.

## Proof

Identify the sets with their cardinals, regarded as initial ordinals.
Of all pairs of different infinite cardinals with isomorphic orders
choose $\kappa<\lambda$ with $\kappa$ least possible.
Fix an isomorphism $\Phi:\mathcal B(\kappa)\to\mathcal B(\lambda)$.
We find a countably infinite subset of $\kappa$ corresponding to an
uncountable subset of $\lambda$.

*Removing images of initial segments.* For each $i<\kappa$ choose
$L_i\subseteq\lambda$ representing the image of the class of $i$,
the initial segment strictly below $i$. Then $|L_i|<\kappa$.
For finite $i$ this follows because finite sets represent the least
element. Otherwise [restriction](katowice-order-restriction.md)
gives $\mathcal B(i)\cong\mathcal B(L_i)$, so $|L_i|\ge\kappa$
would contradict minimality since $|i|<\kappa$. The union of the
$L_i$ has size at most $\kappa\cdot\kappa=\kappa$, so its complement
$L$ in $\lambda$ has size $\lambda$.

*Counting predecessors.* Take $K\subseteq\kappa$ whose class maps
to $[L]$. It is infinite, but $K\cap i$ is finite for every
$i<\kappa$ since $L\cap L_i$ is empty and intersection gives the
greatest lower bound. Indeed a set almost included in each of two
sets is almost included in their intersection since the union of
two finite exceptional sets is finite. The map $x\mapsto |K\cap x|$
is strictly increasing from $K$ into $\mathbb N$ because for $x<y$
in $K$, the point $x$ is a predecessor of $y$ but not of itself.

*Restricting twice.* Restrict to get
$\mathcal B(K)\cong\mathcal B(L)$, then choose a subset of $L$
of size $\aleph_1$ and restrict once more. The corresponding subset
of $K$ is infinite, hence countably infinite. Reindexing both sides
by bijections gives the assertion. $\blacksquare$
