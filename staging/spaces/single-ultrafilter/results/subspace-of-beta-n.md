---
name: 'A subspace of $\beta\mathbb{N}$'
status: lean
lean: TopologyByExample.SingleUltrafilter.isEmbedding_toUltrafilter_hyperfilter
order: 1
references:
  - {source: steen-seebach-2e, locator: "Example 114, p. 136", note: "the space as the integers together with one nonprincipal ultrafilter"}
---
## Statement

Let $\iota : X \to \beta\mathbb{N}$ send each $n \in \mathbb{N}$ to the
principal ultrafilter $\hat{n} = \{A : n \in A\}$ and $p$ to $F$. Then $\iota$
is a homeomorphism of $X$ onto its image
$\{\hat{n} : n \in \mathbb{N}\} \cup \{F\}$, a subspace of the
[Stone–Čech compactification of the natural numbers](../../stone-cech-naturals/index.md).

## Proof

For $A \subseteq \mathbb{N}$ write $\widehat{A} = \{u \in \beta\mathbb{N} : A \in u\}$;
these sets form a base of $\beta\mathbb{N}$. Note that
$\iota^{-1}(\widehat{A}) = A$ if $A \notin F$, and $A \cup \{p\}$ if
$A \in F$, since $\hat{n}$ contains $A$ exactly when $n \in A$.

*$\iota$ is injective.* The principal ultrafilters are distinct, and $F$ is not
principal, since it does not contain the finite set $\{n\}$, which belongs to
$\hat{n}$.

*$\iota$ is continuous.* The preimage of each basic open set $\widehat{A}$ is
$A$ or $A \cup \{p\}$ with $A \in F$, and both are open in $X$.

*$\iota$ is open onto its image.* It suffices to show that for each point
$x \in X$ and each neighbourhood $N$ of $x$ there is an open set $W$ of $\beta\mathbb{N}$
containing $\iota(x)$ with $\iota^{-1}(W) \subseteq N$. If $x = n \in \mathbb{N}$,
take $W = \widehat{\{n\}}$: since $\{n\} \notin F$, its preimage is
$\{n\} \subseteq N$. If $x = p$, then $A = N \cap \mathbb{N}$ is in $F$; take
$W = \widehat{A}$, which contains $F$, and whose preimage is
$A \cup \{p\} \subseteq N$.

Then $\iota(N)$ contains $W \cap \iota(X)$, so it is a neighbourhood of
$\iota(x)$ in the image. Hence $\iota$ maps open sets to sets open in its
image, and being continuous and injective, it is a homeomorphism onto its
image.
$\blacksquare$
