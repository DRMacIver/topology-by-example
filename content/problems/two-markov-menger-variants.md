---
name: Two-cover memory under stronger game hypotheses
origin: here
status: solved-here
settled_by: A single product of two fortissimo spaces witnesses all three failures in ZFC.
lean:
  - declaration: TopologyByExample.FortissimoProduct.strategic
    statement: The second player has a winning Rothberger strategy on the product.
  - declaration: TopologyByExample.FortissimoProduct.not_twoMarkov
    statement: The second player has no winning 2-Markov Menger strategy on the product.
literature_search: 'The paper of Clontz and Dow asks the unrestricted question. A search for 2-Markov Menger strategies and the one-point Lindelöfification did not yield a resolution of these variants.'
properties: [strategically-rothberger, strategically-k-menger, strategically-k-rothberger, 2-markov-menger]
combinations:
  - [strategically-rothberger, ~2-markov-menger]
  - [strategically-k-menger, ~2-markov-menger]
  - [strategically-k-rothberger, ~2-markov-menger]
references:
  - {source: clontz-dow-2018-almost-compatible, locator: "Question 6 in the authors’ manuscript"}
---
## Statement

Can a space fail to be [2-Markov Menger](../properties/2-markov-menger.md)
if the second player has a winning strategy in the Rothberger game?
What if the hypothesis is instead a winning strategy in the $k$-Menger
game, or in the $k$-Rothberger game?

## Solution

Yes in all three cases. The [product of two fortissimo spaces](../spaces/fortissimo-product/index.md)
is [strategically Rothberger](../spaces/fortissimo-product/strategically-rothberger.md)
and [fails the 2-Markov Menger property](../spaces/fortissimo-product/2-markov-menger.md).
Both factors are [anticompact](../families/fortissimo-spaces/values/anticompact.md),
so [every compact subset of their product is finite](../theorems/product-anticompact.md).
The product is therefore
[strategically $k$-Rothberger](../theorems/anticompact-strategically-rothberger-implies-strategically-k-rothberger.md).

A positive answer to any of the three questions also gives a
positive answer to the [ordinary Menger question](two-markov-menger.md).
A winning [Rothberger strategy](../theorems/strategically-rothberger-implies-strategically-menger.md)
or [compact-cover Menger strategy](../theorems/strategically-k-menger-implies-strategically-menger.md)
suffices to win the ordinary Menger game. A winning $k$-Rothberger strategy
[also wins the $k$-Menger game](../theorems/strategically-k-rothberger-implies-strategically-k-menger.md).
