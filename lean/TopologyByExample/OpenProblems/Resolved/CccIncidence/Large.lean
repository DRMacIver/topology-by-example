/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Tuple
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Capture

/-!
# Large sets with small countable subsets

We record the generic conclusion in the form needed to construct free
sequences in the argument of Eisworth, Nyikos and Shelah. A relation
between points and conditions works both for the coordinates of the
forcing and for the projections of banned tuples.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open RowHitting

namespace SpaceData

variable {M : CTM.{u}} (T : SpaceData M.carrier) {P : ForcingPoset M.carrier}
  {G : Set ZFSet.{u}} {i p A : ZFSet.{u}}

/-- A set meeting every member of the indicated filter base, with each of its
countable subsets contained in a ground small set. -/
def LargeSmall (N : Set ZFSet.{u}) (i : ZFSet.{u}) : Prop :=
  ∃ B ∈ N, B ⊆ aleph1In M.carrier ∧
    (∀ α ∈ aleph1In M.carrier, ∃ x ∈ B, T.InCore i α x) ∧
    ∀ A ∈ N, A ⊆ B → IsCountableIn N A →
      ∃ s ∈ sections M.carrier, ZFSet.pair i s ∈ T.ideal ∧ A ⊆ s

/-- Countable subsets of the old point ordinal are old and countable there. -/
theorem old (ht : TotallyProper M.carrier P) (hg : IsGeneric P G)
    (ha : A ∈ (M.extend _ hg).carrier) (hs : A ⊆ aleph1In M.carrier)
    (hc : IsCountableIn (M.extend _ hg).carrier A) : A ∈ M.carrier ∧ IsCountableIn M.carrier A := by
  have := M.model
  have := (M.extend P hg).model
  have hv := ground_countable ht hg aleph1In_mem ha hs hc
  have he := proper_preserves_aleph1 M P ht.isProperIn hg
  obtain ⟨β, hb, h⟩ := exists_bound_of_isCountableIn_aleph1 ha (he.symm ▸ hs) hc
  rw [he] at hb
  exact ⟨hv, isCountableIn_of_subset hv (trans aleph1In_mem hb) (fun _ hx ↦ h _ hx)
    (isCountableIn_of_mem_aleph1In hb)⟩

/-- A definable collection of points witnessed by the generic filter gives
the required set whenever its sections are small and reach each filter member densely. -/
theorem large_of_relation (ht : TotallyProper M.carrier P) (hg : IsGeneric P G)
    (hp : p ∈ G) (hi : i ∈ T.I)
    {Q : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 M.carrier Q)
    (rich : ∀ α ∈ aleph1In M.carrier, ∀ q ∈ P.P, P.Le q p →
      ∃ r ∈ P.P, P.Le r q ∧ ∃ x ∈ aleph1In M.carrier, T.InCore i α x ∧ Q x r)
    (small : ∀ q ∈ P.P, P.Le q p → ∀ A ∈ M.carrier, A ⊆ aleph1In M.carrier →
      IsCountableIn M.carrier A → (∀ x ∈ A, ∃ r ∈ P.P, P.Le q r ∧ Q x r) →
        ∃ s ∈ sections M.carrier, ZFSet.pair i s ∈ T.ideal ∧ A ⊆ s) :
    T.LargeSmall (M.extend _ hg).carrier i := by
  let N := (M.extend P hg).carrier
  have := M.model
  have : TransitiveModel N := (M.extend P hg).model
  have ho : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hm : M.carrier ⊆ N := subset_genericExtension _ hg.one_mem
  let g := genericSet P G
  have hv : g ∈ N := genericSet_mem_genericExtension P hg.toIsFilter
  have hgg {p : ZFSet.{u}} : p ∈ g ↔ p ∈ G := mem_genericSet hg.subset
  let R := ZFSet.pairSep Q (aleph1In M.carrier) P.P
  have hr := hm (pairSep_mem hd ho P.P_mem)
  let B := ZFSet.sep (fun x ↦ ∃ q ∈ g, ZFSet.pair x q ∈ R) (aleph1In M.carrier)
  have hb : B ∈ N := sep_mem_of_definable (by zfdef) (hm ho)
  refine ⟨B, hb, ZFSet.sep_subset, ?_, ?_⟩
  · intro α ha
    have hi' := trans T.labels hi
    have hc := T.core_mem
    have ha' := trans ho ha
    have hdef : Definable1 M.carrier (fun q ↦ ∃ x ∈ aleph1In M.carrier,
        T.InCore i α x ∧ Q x q) := by
      unfold InCore
      zfdef [hd]
    obtain ⟨q, hq, ⟨x, hx, hxc, hxq⟩, -⟩ := hg.meets_definable_denseBelow hp hdef (rich α ha)
    exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, q, hgg.mpr hq,
      TreePoset.pair_mem_sep.mpr ⟨hx, hg.subset hq, hxq⟩⟩, hxc⟩
  intro A ha hs hc
  have hsub : A ⊆ aleph1In M.carrier := fun _ h ↦ (ZFSet.mem_sep.mp (hs h)).1
  obtain ⟨hv', hc'⟩ := old ht hg ha hsub hc
  obtain ⟨q, hq, h⟩ := capture_forall ht hg ho ha hsub hc hd fun x hx ↦ by
    obtain ⟨-, r, hr, hxr⟩ := ZFSet.mem_sep.mp (hs hx)
    exact ⟨r, hgg.mp hr, (TreePoset.pair_mem_sep.mp hxr).2.2⟩
  obtain ⟨r, -, hrp, hrq⟩ := hg.directed hp hq
  refine small r hrp.mem_left hrp A hv' hsub hc' fun x hx ↦ ?_
  obtain ⟨s, h₁, h₂, h₃⟩ := h x hx
  exact ⟨s, h₁, hrq.trans h₂, h₃⟩

/-- Every listed coordinate has the required generic set. -/
theorem listed (hr : T.Regular) (hs : T.Safe) (hb : ∀ i ∈ T.I, ∃ D, T.NeighbourhoodBase i D)
    (hg : IsGeneric T.poset G) (hi : i ∈ T.I) :
    T.LargeSmall (M.extend _ hg).carrier i := by
  have := M.model
  have hiv := trans T.labels hi
  have hd := T.decreasing hb
  refine T.large_of_relation (T.of_bases hr hs hb).1 hg hg.one_mem hi
    (Q := fun x p ↦ ZFSet.pair i x ∈ p) (by zfdef) ?_ ?_
  · intro α ha q hq _
    obtain ⟨β, hβ, ht⟩ := T.add_tuple hr hs hd hq
    obtain ⟨γ, hγ, hαγ, hβγ⟩ : ∃ γ ∈ aleph1In M.carrier, α ∈ γ ∧ β ∈ γ := by
      obtain ⟨δ, hδ, h⟩ := threshold isOrdinal_aleph1In ha hβ
      exact ⟨_, isLimitOrdinal_aleph1In.2.2 _ hδ, h _ (isLimitOrdinal_aleph1In.2.2 _ hδ)
        (ZFSet.mem_insert _ _)⟩
    obtain ⟨D, hD⟩ := hb i hi
    obtain ⟨x, hx, hx'⟩ := hD.centres γ hγ
    have hpt : ZFSet.pair i x ∈ T.points := ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩
    have hy : ({ZFSet.pair i x} : ZFSet.{u}) ∈ T.scheme.sets :=
      T.scheme.mem_sets.mpr ⟨singleton_mem (trans T.points_mem hpt),
        fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hpt⟩
    have hle := ht _ hy (by simp) fun j _ y _ h ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)
      exact ⟨hd _ hi β hβ γ hγ hβγ _ hx hx'.1,
        fun _ _ h' ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h')).2.symm⟩
    exact ⟨_, hle.mem_left, hle, _, hx, hd _ hi α ha γ hγ hαγ _ hx hx'.1,
      ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl))⟩
  intro q hq _ A _ has _ h
  obtain ⟨s, hsec, hj, hin⟩ := T.small_cover hr hq hi
  refine ⟨s, hsec, hj, fun x hx ↦ hin x (has hx) ?_⟩
  obtain ⟨r, -, hqr, hx'⟩ := h x hx
  exact (T.scheme.system.le_iff.mp hqr).2.2 hx'

end SpaceData

end TopologyByExample.Forcing.ENS
