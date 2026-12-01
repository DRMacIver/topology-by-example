---
value: true
status: lean
lean: instance
---
## Proof

The retained remainder $\Lambda\setminus\mathbb R$ is closed and countably compact. To see this, take a sequence $q_i$ in that remainder. Choose open neighbourhoods $T_i$ of $H$ in $\beta\mathbb R$ whose closures omit $q_i$. Around each natural number $n$, intersect $(n-1,n+1)$ with the real traces of $T_0,\ldots,T_n$, and let $O$ be their union. For each $i$, the closure of $j(O)$ is contained in $\overline{T_i}$ together with a compact real interval image, so it omits the nonreal point $q_i$.

Each $q_i$ consequently belongs to the hull of $\mathbb R\setminus O$. This closed real set avoids $\mathbb N$, so its hull avoids $H$. The closure of the sequence therefore lies in the retained remainder and is compact. Every sequence in the remainder has a cluster point there, proving countable compactness.

Now cover Λ by this closed remainder and the compact images of $[-n,n]$. Given a countable open cover, choose finitely many members covering each of these closed countably compact sets. At stage $n$, remove the union of all earlier closed sets from the selected open sets. A point is covered at its first stage and belongs to only finitely many resulting sets. This is a point-finite open refinement. $\blacksquare$
