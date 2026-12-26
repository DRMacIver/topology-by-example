---
name: 'Rothberger selection on the alphabet'
kind: transfer
operator: short-words
clauses:
  - [~result.anticompact, ~result.k-rothberger, arg1.omega-rothberger]
status: lean
lean: TopologyByExample.ShortWord.omegaRothberger
---
## Statement

If the [space of finite words](../operators/short-words.md) $W(X)$
is [anticompact](../properties/anticompact.md) and
[$k$-Rothberger](../properties/k-rothberger.md), then $X$ is
[$\omega$-Rothberger](../properties/omega-rothberger.md).

## Proof

Replace each member $V$ of an $\omega$-cover of $X$ by the open set
of all words on $V$. This is proper since it misses the one-letter
word for any $x\notin V$. The resulting family is a $k$-cover. Each
compact set of words is finite and the letters it uses lie together
in one member of the original cover.

Do this for each cover in a sequence. Select one member of each
$k$-cover so that the selected sets form a $k$-cover. Restrict them
to the one-letter words to obtain an $\omega$-cover of $X$, since a
finite collection of such words is compact. $\blacksquare$
