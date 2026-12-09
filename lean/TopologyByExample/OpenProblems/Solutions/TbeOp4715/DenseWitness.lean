/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4715.Compression
public import Mathlib.Topology.Compactness.Compact

/-!
# Dense sets of large density from non-small sequences

Let `X` be a compact Hausdorff space and let `(κ i, p i)`, for `i` in a linearly ordered index
type, be regular uncountable cardinals with `κ i`-sequences of nonempty open sets whose index sets
are not small, such that fewer than `κ i` pairs `(j, α)` have `j < i`. Then the set `Y` of points
`x` for which every set `{α | x ∈ p i α}` is small is dense, and no subset of `Y` of size less than
some `κ i` is dense (`exists_dense_forall_not_dense`).

Density uses compactness: for a nonempty open `b` with closure inside a given open set, the sets
`b \ closure (p i α)` with `α` outside the generators of the finite combinations of `b` with earlier
terms form a centred family, and a point in the intersection of their closures lies in `Y`. This
follows the construction in Juhász–Shelah, *`π(X) = δ(X)` for compact `X`*, Topology Appl. 32
(1989).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4715

open Set Cardinal

universe u v

variable {X : Type u} [TopologicalSpace X]

/-- If `c` is nonempty and no member of the finite set `F` lies in the generator of `c`, then
`c \ closure (⋃ α ∈ F, q α)` is nonempty. -/
theorem nonempty_sdiff_closure_of_forall_notMem_genSet {W : Type v} [LinearOrder W]
    (q : W → Set X) {c : Set X} (hc : c.Nonempty) (F : Finset W)
    (hF : ∀ α ∈ F, α ∉ genSet q c) : (c \ closure (⋃ α ∈ F, q α)).Nonempty := by
  classical
  induction F using Finset.induction_on_max with
  | empty => simpa using hc
  | insert a F hlt ih =>
    have ih := ih fun α hα ↦ hF α (Finset.mem_insert_of_mem hα)
    have ha := hF a (Finset.mem_insert_self a F)
    simp only [genSet, mem_ofPred_eq, not_exists, not_and] at ha
    obtain ⟨y, hy, hya⟩ := not_subset.1 (ha F hlt ih)
    refine ⟨y, hy.1, ?_⟩
    rw [Finset.set_biUnion_insert, closure_union]
    exact fun h ↦ h.elim hya hy.2

/-- **Dense witness** (Juhász–Shelah). In a compact Hausdorff space, a family of non-small
sequences at regular uncountable cardinals `κ i`, with fewer than `κ i` terms at smaller indices,
yields a dense set no subset of which of size less than some `κ i` is dense. -/
theorem exists_dense_forall_not_dense [CompactSpace X] [T2Space X] {ι : Type u} [LinearOrder ι]
    (κ : ι → Cardinal.{u}) (hunc : ∀ i, ℵ₀ < κ i) (hreg : ∀ i, (κ i).IsRegular)
    (p : ∀ i, (κ i).ord.ToType → Set X) (hp : ∀ i α, p i α ∈ openNonempty X)
    (hprop : ∀ i, ¬ IsSmall (κ i) (p i) univ)
    (hsum : ∀ i, #{x : Σ j, (κ j).ord.ToType // x.fst < i} < κ i) :
    ∃ Y : Set X, Dense Y ∧ ∀ Z ⊆ Y, ∀ i, #Z < κ i → ¬ Dense Z := by
  classical
  refine ⟨{x | ∀ i, IsSmall (κ i) (p i) {α | x ∈ p i α}}, ?_, ?_⟩
  · rw [dense_iff_inter_open]
    rintro U hU ⟨x, hx⟩
    obtain ⟨t, ht, htc, htU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hx)
    have hb : (interior t).Nonempty := ⟨x, mem_interior_iff_mem_nhds.2 ht⟩
    have hbU : closure (interior t) ⊆ U := (closure_minimal interior_subset htc).trans htU
    let P : Finset (Σ j, (κ j).ord.ToType) → Set X := fun G ↦ ⋃ x ∈ G, p x.fst x.snd
    let S : ι → Set (Set X) := fun i ↦
      range fun G : Finset {x : Σ j, (κ j).ord.ToType // x.fst < i} ↦
        interior t \ closure (⋃ x ∈ G, p x.val.fst x.val.snd)
    have hSopen : ∀ i, ∀ s ∈ S i, IsOpen s := by
      rintro i _ ⟨G, rfl⟩
      exact isOpen_interior.sdiff isClosed_closure
    have hScard : ∀ i, #(S i) < κ i := fun i ↦
      mk_range_le.trans_lt (mk_finset_lt (hunc i) (hsum i))
    let A : ∀ i, Set (κ i).ord.ToType := fun i ↦ ⋃ s ∈ S i, genSet (p i) s
    let K : Set (Σ j, (κ j).ord.ToType) := {x | x.snd ∉ A x.fst}
    have hcent : ∀ G : Finset (Σ j, (κ j).ord.ToType), (∀ x ∈ G, x ∈ K) →
        (interior t \ closure (P G)).Nonempty := by
      intro G
      induction G using Finset.strongInduction with
      | H G IHG =>
        intro hGK
        rcases G.eq_empty_or_nonempty with rfl | hGne
        · simpa [P] using hb
        obtain ⟨i, hiG, himax⟩ : ∃ i ∈ G.image Sigma.fst, ∀ j ∈ G.image Sigma.fst, j ≤ i :=
          ⟨_, Finset.max'_mem _ (hGne.image _), fun j hj ↦ Finset.le_max' _ j hj⟩
        have hi : ∀ x ∈ G, x.fst ≤ i := fun x hx ↦ himax _ (Finset.mem_image_of_mem _ hx)
        obtain ⟨x₀, hx₀, hx₀i⟩ := Finset.mem_image.1 hiG
        let Glow := G.filter fun x ↦ x.fst < i
        have hlow : Glow ⊂ G := Finset.filter_ssubset.2 ⟨x₀, hx₀, by simp [hx₀i]⟩
        have hc := IHG Glow hlow fun x hx ↦ hGK x (Finset.mem_of_mem_filter x hx)
        have hcS : interior t \ closure (P Glow) ∈ S i := by
          refine ⟨Glow.subtype fun x ↦ x.fst < i, ?_⟩
          simp only [P]
          congr 2
          ext y
          simp only [mem_iUnion, Finset.mem_subtype, exists_prop]
          constructor
          · rintro ⟨x, hx, hy⟩
            exact ⟨x.val, hx, hy⟩
          · rintro ⟨x, hx, hy⟩
            exact ⟨⟨x, (Finset.mem_filter.1 hx).2⟩, hx, hy⟩
        let F : Finset (κ i).ord.ToType :=
          G.preimage (Sigma.mk (β := fun j ↦ (κ j).ord.ToType) i) sigma_mk_injective.injOn
        have hF : ∀ α ∈ F, α ∉ genSet (p i) (interior t \ closure (P Glow)) :=
          fun α hα h ↦ hGK _ (Finset.mem_preimage.1 hα) (mem_biUnion hcS h)
        have key := nonempty_sdiff_closure_of_forall_notMem_genSet (p i) hc F hF
        have hPG : P G = P Glow ∪ ⋃ α ∈ F, p i α := by
          ext y
          simp only [P, Glow, F, mem_union, mem_iUnion, Finset.mem_filter, Finset.mem_preimage,
            exists_prop]
          constructor
          · rintro ⟨⟨j, α⟩, hx, hy⟩
            rcases (hi _ hx).lt_or_eq with h | h
            · exact Or.inl ⟨⟨j, α⟩, ⟨hx, h⟩, hy⟩
            · simp only at h
              subst h
              exact Or.inr ⟨α, hx, hy⟩
          · rintro (⟨x, ⟨hx, -⟩, hy⟩ | ⟨α, hα, hy⟩)
            · exact ⟨x, hx, hy⟩
            · exact ⟨⟨i, α⟩, hα, hy⟩
        rw [hPG, closure_union, ← sdiff_sdiff]
        exact key
    let T : {G : Finset (Σ j, (κ j).ord.ToType) // ∀ x ∈ G, x ∈ K} → Set X :=
      fun G ↦ closure (interior t \ closure (P G.val))
    have hTmono : ∀ G₁ G₂ : Finset (Σ j, (κ j).ord.ToType), G₁ ⊆ G₂ →
        closure (interior t \ closure (P G₂)) ⊆ closure (interior t \ closure (P G₁)) := by
      intro G₁ G₂ h
      refine closure_mono (sdiff_subset_sdiff_right (closure_mono fun y hy ↦ ?_))
      simp only [P, mem_iUnion, exists_prop] at hy ⊢
      obtain ⟨x, hx, hy⟩ := hy
      exact ⟨x, h hx, hy⟩
    have : Nonempty {G : Finset (Σ j, (κ j).ord.ToType) // ∀ x ∈ G, x ∈ K} :=
      ⟨⟨∅, by simp⟩⟩
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed T
      (fun G₁ G₂ ↦ ⟨⟨G₁.val ∪ G₂.val, fun x hx ↦ (Finset.mem_union.1 hx).elim
          (G₁.property x) (G₂.property x)⟩,
        hTmono _ _ Finset.subset_union_left, hTmono _ _ Finset.subset_union_right⟩)
      (fun G ↦ (hcent G.val G.property).closure) (fun _ ↦ isClosed_closure.isCompact)
      (fun _ ↦ isClosed_closure)
    refine ⟨y, hbU (closure_mono sdiff_subset (mem_iInter.1 hy ⟨∅, by simp⟩)), fun i ↦ ?_⟩
    refine ⟨S i, hSopen i, hScard i, fun α hα ↦ ?_⟩
    by_contra hαA
    have hK : (⟨i, α⟩ : Σ j, (κ j).ord.ToType) ∈ K := hαA
    have hyT := mem_iInter.1 hy ⟨{⟨i, α⟩}, by simpa using hK⟩
    have hsub : closure (interior t \ closure (p i α)) ⊆ (p i α)ᶜ :=
      closure_minimal (fun z hz hz' ↦ hz.2 (subset_closure hz')) (hp i α).1.isClosed_compl
    exact hsub (by simpa [T, P] using hyT) hα
  · intro Z hZ i hZi hZd
    choose S hSopen hScard hScover using fun z : Z ↦ hZ z.property i
    have hcard : #(⋃ z, S z) < κ i :=
      (card_iUnion_lt_iff_forall_of_isRegular (hreg i) hZi).2 hScard
    have hnot : ¬ Set.univ ⊆ ⋃ s ∈ ⋃ z, S z, genSet (p i) s := fun h ↦
      hprop i ⟨⋃ z, S z, fun s hs ↦ (mem_iUnion.1 hs).elim fun z hz ↦ hSopen z s hz, hcard, h⟩
    obtain ⟨α, -, hα⟩ := not_subset.1 hnot
    obtain ⟨z, hzp, hzZ⟩ := hZd.inter_open_nonempty _ (hp i α).1 (hp i α).2
    obtain ⟨s, hs, hαs⟩ := mem_iUnion₂.1 (hScover ⟨z, hzZ⟩ hzp)
    exact hα (mem_biUnion (mem_iUnion.2 ⟨_, hs⟩) hαs)

end TopologyByExample.OpenProblems.Solutions.TbeOp4715
