---
name: 'Finite support and section tests for the orthogonal of a direct sum'
kind: general
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.mem_orth_directSum_iff
references:
  - source: guevara-uzcategui-2018-orthogonal
    locator: '§2, Lemma 2.2(ii) and Lemma 2.3, p. 5'
    note: 'The support formula and the Fréchet property for sums over a sequence of infinite columns.'
---
## Statement

Let $(D_i)_{i\in E}$ be pairwise disjoint sets and let
$\mathcal I_i$ be a [Fréchet ideal](transversal-orthogonal-ideal.md)
on $D_i$ for each $i\in E$. Put $D=\bigcup_{i\in E}D_i$ and
$\mathcal I=\bigoplus_{i\in E}\mathcal I_i$. For $B\subseteq D$
write $B_i=B\cap D_i$ and call
$\operatorname{supp}(B)=\{i\in E:B_i\ne\emptyset\}$ its *support*.

Then
$$
 B\in\mathcal I^\perp
 \quad\Longleftrightarrow\quad
 \operatorname{supp}(B)\text{ is finite and }
 B_i\in\mathcal I_i^\perp\text{ for every }i\in E.
$$

## Proof

*From orthogonality to the two tests.* Suppose
$B\in\mathcal I^\perp$. Take one point of $B$ in each occupied
column $D_i$. The resulting subset of $B$ belongs to $\mathcal I$
because its sections are singletons or empty. Its intersection with
$B$ must therefore be finite, so $B$ has finite support.

Every $A_i\in\mathcal I_i$ belongs to $\mathcal I$ when placed in
column $i$ with all other sections empty. Thus $B_i\cap A_i$ is
finite, proving $B_i\in\mathcal I_i^\perp$.

*From the two tests to orthogonality.* For $A\in\mathcal I$,
$$
 A\cap B=\bigcup_{i\in\operatorname{supp}(B)}(A_i\cap B_i).
$$
This is a finite union of finite sets. $\blacksquare$

## The double orthogonal

The sum is again Fréchet. For $A\notin\mathcal I$ some section
$A_i$ lies outside $\mathcal I_i$. As $\mathcal I_i$ is Fréchet,
$A_i$ contains an infinite $B_i\in\mathcal I_i^\perp$. The formula
places this $B_i$ in $\mathcal I^\perp$ on the whole ground set,
so $A\notin\mathcal I^{\perp\perp}$. The reverse inclusion
$\mathcal I\subseteq\mathcal I^{\perp\perp}$ holds for every family.
$\blacksquare$
