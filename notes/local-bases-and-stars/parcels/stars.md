# Star selections

Two arguments to check in Lean concern stars of unions of cover
members. The sizes to consider are finite and countable.

* **Locally finite families.** Suppose every nonempty open set
  contains the closure of a singleton. This holds in R₀ spaces and
  in quasi-regular spaces. Given a locally finite family of nonempty
  open sets $U_i$, choose $u_i$ with $\overline{\{u_i\}}\subseteq U_i$.
  Each point has an open neighbourhood meeting finitely many $U_i$.
  For those indices intersect the neighbourhood with $U_i$ when the
  point belongs to the chosen closure and with the complement of that
  closure otherwise. Any resulting neighbourhood containing $u_i$ is
  contained in $U_i$. Consequently a subfamily with full star must
  meet every $U_i$. This bounds the size of the index set.
  Apply the finite bound to feeble compactness and the countable bound
  to a σ-locally finite π-base.
* **Locally countable families.** In a locally ccc space every
  disjoint family of nonempty open sets is locally countable. If
  open sets are countable unions of closed sets, apply the
  [star-Lindelöf subcover theorem](../../../content/theorems/star-lindelof-locally-countable-cover.md)
  to each closed piece of the union. The subfamilies together must
  contain every member.

The first parcel concerns the locally finite argument, the second
the local chain condition and networks. Both use the existing star
cover definitions, with implications checked before inclusion.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
