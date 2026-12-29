---
name: 'Countable $\pi$-character in semiregular Fréchet–Urysohn spaces'
kind: implication
hypotheses: [semiregular, frechet-urysohn, locally-countable-k-network]
conclusion: countable-pi-character
status: lean
lean: TopologyByExample.LocallyCountableKNetwork.piCharacter_of_frechet_semiregular
---
## Statement

Every [semiregular](../properties/semiregular.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space that
[locally has a countable $k$-network](../properties/locally-countable-k-network.md)
has [countable $\pi$-character](../properties/countable-pi-character.md).

## Proof

At $x$ take the interior $V$ of a neighbourhood with a countable
$k$-network. Its traces form a countable $k$-network on $V$, since
compact subsets of $V$ remain compact in the neighbourhood.
The Fréchet–Urysohn property passes to subspaces, and
semiregularity passes to $V$ because taking closures and interiors
commutes with restriction to open sets.
Thus $V$ has a [σ-locally finite $\pi$-base](semiregular-frechet-k-network-imply-pi-base.md).

The $k$-network is a [countable network](countable-k-network-implies-countable-network.md),
so $V$ is [Lindelöf](countable-network-implies-hereditarily-lindelof.md).
It therefore has a [countable $\pi$-base](weakly-lindelof-sigma-locally-finite-pi-base-imply-countable-pi-weight.md).
Since $V$ is open, these sets are open in the whole space and give
a local $\pi$-base at $x$. $\blacksquare$
