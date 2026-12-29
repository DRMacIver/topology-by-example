/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBook.Basic
public import TopologyByExample.Forcing.Boolean.Product.Generic

/-!
# A preparation step for free sets

After a further ccc forcing on a finite support domain, a single thin relation
receives embeddings of all thin relations from the ccc extension of the old
ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBook

/-- A forcing which prepares a common relation for every ccc order on a given
finite support domain of size at most the first uncountable cardinal. -/
@[expose] def Prepares (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ α ∈ aleph2In N.carrier, ∀ P : ForcingPoset N.carrier, P.P = fsDomain N.carrier α →
    HasCCC N.carrier P → ∀ G, ∀ hg : IsGeneric Q G, ∀ K, ∀ hk : IsGeneric (P.after hg) K,
      ∃ U, FreePoset.Thin ((N.extend _ hg).extend _ hk).carrier U ∧
      ∀ S, FreePoset.Thin (N.extend P hk.of_lift).carrier S →
        ∃ e ∈ ((N.extend _ hg).extend _ hk).carrier,
          FreeBranches.Embeds ((N.extend _ hg).extend _ hk).carrier S e U

end TopologyByExample.Forcing.FreeBook
