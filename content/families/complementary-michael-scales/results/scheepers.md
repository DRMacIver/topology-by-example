---
name: 'From ultrafilter selections to the Scheepers property'
order: 2
status: lean
lean: TopologyByExample.MichaelScale.Chooses.scheepers
---
## Statement

A [$U$-Menger](selection.md) space is Scheepers. This means that
given a sequence of open covers without finite subcovers one can
select a finite subfamily of each so that the resulting unions form
an $\omega$-cover. Every finite set must be contained in one of the
unions.

## Proof

For each point of a finite set, the set of successful indices belongs
to $U$. Their intersection belongs to $U$, so a common successful index
exists. No union is the whole space, by the hypothesis on the covers. $\blacksquare$
