---
name: The Kolmogorov quotient preserves and reflects the existence of an H-space structure
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: h-space
status: lean
lean: TopologyByExample.KolmogorovQuotient.admitsHSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space
$X$ admits an [H-space structure](../properties/h-space.md) if and only
if $X$ does.

## Proof

Let $q \colon X \to Q$ be the quotient map. Any section $s$ of $q$
is [continuous](kolmogorov-quotient-homotopy-equivalence.md).

*From $X$ to $Q$.* Given a multiplication $\mu$ on $X$ with homotopy
unit $e$, choose $s$ with $s(q(e))=e$. Use the multiplication
$(a,b) \mapsto q(\mu(s(a),s(b)))$ on $Q$. The product of $q(e)$ with
itself is $q(e)$. Composing the unit homotopies with $s$ on the source
and $q$ on the target gives homotopies from the two translations by
$q(e)$ to the identity of $Q$, fixing $q(e)$.

*From $Q$ to $X$.* Given a multiplication $\nu$ on $Q$ with homotopy
unit $u$, put $e=s(u)$ and use
$(x,y) \mapsto s(\nu(q(x),q(y)))$ on $X$. The product of $e$ with
itself is $e$. Composing the unit homotopies with $q$ on the source
and $s$ on the target deforms the translations by $e$ to $s \circ q$,
fixing $e$. Finally deform $s \circ q$ to the identity, switching maps
at time $1$. This is continuous because $s(q(x))$ and $x$ belong to
exactly the same open sets, and it fixes $e$. $\blacksquare$
