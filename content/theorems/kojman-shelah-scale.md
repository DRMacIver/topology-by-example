---
name: A normalized scale of length $\omega_{\omega+1}$
kind: general
status: lean
lean: TopologyByExample.KojmanShelah.exists_scale
references:
- {source: kojman-shelah-dowker, locator: "§2, Theorem 1 and Claims 3–4", note: "Here the normalization is taken at every stage without an immediate predecessor. Claim 3 requires it at stages of uncountable cofinality."}
---
## Statement

There is an infinite $S\subseteq\{2,3,\ldots\}$ and a sequence
$(f_\alpha)_{\alpha<\lambda}$ in $\prod_{k\in S}\omega_k$, where
$\lambda=\omega_{\omega+1}$, with the following properties.

* If $\alpha<\beta$ then $f_\alpha<^* f_\beta$, where $<^*$ means strict
  inequality at all but finitely many coordinates.
* Every member of the product is $<^*$ some $f_\alpha$ whose coordinates
  all have cofinality $\aleph_1$.
* At any stage $\delta$ with no immediate predecessor, if the earlier
  functions have a least upper bound in the product, $f_\delta$ agrees
  with it except at finitely many coordinates. An upper bound strictly
  dominates each earlier function eventually. It is least if it is
  eventually at most each other ordinal-valued upper bound.

## Proof

Take a [cofinal family](kojman-shelah-cofinal.md)
$(g_\alpha)_{\alpha<\lambda}$ on $S$. At a stage with no immediate
predecessor use a least upper bound when one exists in the product.
Any two such bounds agree eventually. At every other stage $\alpha$,
index the earlier functions together with $g_\alpha$ by distinct
ordinals below $\omega_\omega$. At $k\in S$ take the supremum of their
$k$th values over indices below $\omega_{k-1}$ and add $\omega_1$ on
the right. Regularity of $\omega_k$ and $k\ge 2$ keep the result below
$\omega_k$, and its cofinality is $\aleph_1$. Each earlier function is
dominated eventually by this choice.

To ensure that every $g_\beta$ is dominated, also include $g_\beta$ in
this list at stage $\beta+1$. This does not change the size bound and
gives cofinality already among the successor stages. $\blacksquare$
