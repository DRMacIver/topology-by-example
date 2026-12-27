/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Cofinal

/-!
# One proper step for a stationary-domain P-ideal on a Souslin branch

The hypothesis is a pair of names with the stationary tallness
alternative. The output is a proper iterand preserving the tree and
a selected relation whose positive conclusion survives all later
proper forcing preserving the tree.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel CohenSymmetry StationaryIdeal

namespace IdealRead

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B L U X Y S J R T D f g t s r i j k b a p Ω δ α β γ : ZFSet.{u}}

open TreeTrace CoherentTree SouslinPair

namespace Data

variable (D : Data V)
  {M : CTM.{u}} (E : Data M.carrier) {G : Set ZFSet.{u}} (hg : IsGeneric E.treePoset G)

/-- An iteration interface that permits new countable sets in the
tail extension. Only old memberships in the domain and the ideal
have to persist along the final branch. -/
def Solves (Q : ForcingPoset M.carrier) : Prop :=
  ∀ G, ∀ hg : IsGeneric Q G,
    IsBinarySouslinTreeIn (M.extend _ hg).carrier E.T ∧
    ∀ (P : ForcingPoset (M.extend _ hg).carrier), IsProperIn (M.extend _ hg).carrier P →
    ∀ K, ∀ hk : IsGeneric P K,
    ∀ (ht : E.T ∈ ((M.extend _ hg).extend _ hk).carrier)
      (hs : IsBinarySouslinTreeIn ((M.extend _ hg).extend _ hk).carrier E.T),
    ∀ H, ∀ hh : IsGeneric (b3SouslinTreePoset E.T ht hs) H,
    let W := (((M.extend _ hg).extend _ hk).extend _ hh).carrier
    ∀ S J, J ∈ W → IdealAt W ZFSet.omega S J → E.domain H ⊆ S → E.ideal H ⊆ J →
      Outcome W ZFSet.omega (aleph1In W) S J

/-- The actual ladder forcing solves the named ideal even after a proper tail. -/
theorem schedule_solves {C : ZFSet.{u}} (hv : E.Valid) (h : Schedule E f g C) :
    E.Solves h.ladder.poset := by
  intro G hg
  refine ⟨h.ladder.souslin_extension hg, ?_⟩
  intro P hp K hk ht hs H hh W S J hj hi hx hy
  have hn := (M.extend _ hg).model
  have hv' := ((M.extend _ hg).extend _ hk).model
  have hsub : (M.extend _ hg).carrier ⊆ ((M.extend _ hg).extend _ hk).carrier :=
    subset_genericExtension P hk.one_mem
  have he := (proper_preserves_aleph1 _ P hp hk).trans
    (proper_preserves_aleph1 M _ h.ladder.proper hg)
  have hf := TreeTrace.preserve hk hp (h.ladder.tree_mem hg) (h.ladder.recorded_mem hg)
    (h.ladder.frequent hg (h.thick hv) (h.rich hv) ∅)
  refine h.ladder.solves hg (N := (M.extend _ hg).extend _ hk) hsub he hs hh hf hj hi hx ?_
  have hbase : M.carrier ⊆ ((M.extend _ hg).extend _ hk).carrier :=
    fun _ h ↦ hsub (subset_genericExtension _ hg.one_mem h)
  have hh' := restrict_generic hbase E.tree E.souslin hh
  exact fun t ht ↦ hy (h.on_branch hh' ht)

/-- The stationary ideal step under CH. No cardinal arithmetic above
the continuum and no iteration hypotheses are required. -/
theorem step (hch : CHIn M.carrier) (hv : E.Valid) :
    ∃ Q : ForcingPoset M.carrier, IsProperIn M.carrier Q ∧ ProperIteration.IsPicIn M.carrier Q ∧
      RowHitting.TotallyProper M.carrier Q ∧ E.Solves Q := by
  obtain ⟨f, g, h⟩ := E.choose_all hv hch
  obtain ⟨C, hc, hcl, hz, hcut⟩ := E.sync h
  let u : Schedule E f g C := ⟨h, hc, hcl, hz, hcut⟩
  exact ⟨_, u.ladder.proper, u.ladder.pic, u.ladder.total, E.schedule_solves hv u⟩

end Data

end IdealRead

end TopologyByExample.Forcing.TreePromises
