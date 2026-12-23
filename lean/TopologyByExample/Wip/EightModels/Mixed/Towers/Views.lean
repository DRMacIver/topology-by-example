/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.Towers.Relations

public import TopologyByExample.Wip.EightModels.Mixed.Towers.Layers

/-!
# Views of conditions at the stage of a thread

Let `σ` be a cut at which threads are formed. The view of a condition at an earlier cut `θ` is the
set of all conditions at `θ` which the condition allows. At all sufficiently late cuts every member
of the view is compatible with the condition, and the view has a member below each condition at `θ`
which is above some extension of the condition.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel

namespace Frame

variable {M : CTM.{u}} {F : Frame M} {C a e g h h' k k' p p' q q' r w θ ν σ : ZFSet.{u}}

/-- The pair of `k` and `p` belongs to the view at `θ` of the condition with the tail `e` and the
prefix `q`. -/
structure Vw (F : Frame M) (C σ e q θ k p : ZFSet.{u}) : Prop where
  tail : InH C θ k
  pre : F.Pre σ p
  le : F.P.Le p q
  inV : F.InV C σ e θ k p

/-- The pair of `k` and `p` is a reduct at the cut `θ` of the pair of `h` and `q`, among conditions
with prefixes at `σ`. -/
def Rd (F : Frame M) (C σ θ k p h q : ZFSet.{u}) : Prop :=
  InH C θ k ∧ F.Pre σ p ∧ ∀ k' p', InH C θ k' → F.Pre σ p' → F.LE C k' p' k p →
    ∃ h' q', InH C (insert σ σ) h' ∧ F.Pre σ q' ∧ F.LE C h' q' h q ∧ F.LE C h' q' k' p'

variable (hC : F.IsSystem C) (hσ : σ ∈ F.κ)

include hC hσ

/-- Restricting the prefix to `σ` keeps comparisons of tails born at `σ` or before. -/
theorem LE.pre (hh' : InH C (insert σ σ) h') (hh : InH C (insert σ σ) h) (hq : F.Pre σ q)
    (hle : F.LE C h' q' h q) : F.LE C h' (Forcing.restrict q' σ) h q := by
  have h₁ := F.restrict_mono _ _ hle.1 σ hσ
  rw [hq.restrict_eq] at h₁
  exact ⟨h₁, (Seg.le_restrict_iff hC ⟨F.κ_ord.isTransitive _ hσ, F.κ_ord.mem hσ⟩ (fun _ ↦ id) hh' hh
    hle.1.mem_left).mpr hle.2⟩

omit hC in
theorem insert_subset_κ : insert σ σ ⊆ F.κ := fun _ hx ↦
  (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hσ) (F.κ_ord.isTransitive _ hσ ·)

omit hC in
theorem Cut.subset (hθ : F.Cut σ θ) : θ ⊆ insert σ σ := fun _ hx ↦
  ZFSet.mem_insert_of_mem _ ((F.κ_ord.mem hσ).isTransitive _ hθ.1 hx)

/-- Reducts exist, below two given conditions. -/
theorem exists_rd (hθ : F.Cut σ θ) (hh : InH C (insert σ σ) h) (hq : F.Pre σ q) (hk : InH C θ k)
    (hk' : InH C θ k') (hp : F.Pre σ p) (hp' : F.Pre σ p') (h₁ : F.LE C h q k p)
    (h₂ : F.LE C h q k' p') : ∃ h₀ q₀, F.Rd C σ θ h₀ q₀ h q ∧ F.LE C h₀ q₀ k p ∧
      F.LE C h₀ q₀ k' p' := by
  have hσo := F.κ_ord.mem hσ
  have hs := insert_subset_κ hσ
  have hθs := hθ.subset hσ
  have hO := orders_κ hC
  obtain ⟨h₀, q₀, ⟨hh₀, hq₀, hred⟩, h₃, h₄⟩ := hC.exists_reduct hs (ZFSet.isOrdinal_succ hσo) hθs
    (hσo.mem hθ.1) hθ.2.1 hθ.2.2 hh hq.1 hk hk' h₁ h₂
  have hb : F.b ⊆ σ := hθ.2.1.trans (hσo.isTransitive _ hθ.1)
  refine ⟨h₀, restrict q₀ σ, ⟨hh₀, pre_restrict hσ hq₀.mem_left, fun k₁ p₁ hk₁ hp₁ hle ↦ ?_⟩,
    h₃.pre hC hσ (hh₀.mono hθs) (hk.mono hθs) hp, h₄.pre hC hσ (hh₀.mono hθs) (hk'.mono hθs) hp'⟩
  obtain ⟨s, hs₁, hs₂⟩ := F.glue σ hσ hb q₀ hq₀.mem_left p₁ hp₁.1 hp₁.2 hle.1
  obtain ⟨h₅, q₅, hh₅, h₆, h₇⟩ := hred k₁ s hk₁ ⟨hs₁, hO.mono _ _ hs₂ _ _
    ((hk₁.mono hθs).mono hs) ((hh₀.mono hθs).mono hs) hle.2⟩
  exact ⟨h₅, restrict q₅ σ, hh₅, pre_restrict hσ h₆.1.mem_left, h₇.pre hC hσ hh₅ hh hq,
    LE.pre hC hσ hh₅ (hk₁.mono hθs) hp₁ ⟨h₆.1.trans hs₂, h₆.2⟩⟩

/-- Reducts of stronger conditions are reducts. -/
theorem Rd.weaken (H : F.Rd C σ θ k p h q) (hh : InH C (insert σ σ) h)
    (hh' : InH C (insert σ σ) h') (hle : F.LE C h q h' q') : F.Rd C σ θ k p h' q' := by
  refine ⟨H.1, H.2.1, fun k₁ p₁ hk₁ hp₁ h₁ ↦ ?_⟩
  obtain ⟨h₂, q₂, hh₂, hq₂, h₃, h₄⟩ := H.2.2 k₁ p₁ hk₁ hp₁ h₁
  have hs := insert_subset_κ hσ
  exact ⟨h₂, q₂, hh₂, hq₂, h₃.trans hC (hh₂.mono hs) (hh.mono hs) (hh'.mono hs) hle, h₄⟩

/-- Conditions below reducts are reducts. -/
theorem Rd.mono (H : F.Rd C σ θ k p h q) (hθ : F.Cut σ θ) (hk : InH C θ k') (hp : F.Pre σ p')
    (hle : F.LE C k' p' k p) : F.Rd C σ θ k' p' h q := by
  have hs := (hθ.subset hσ).trans (insert_subset_κ hσ)
  exact ⟨hk, hp, fun k₁ p₁ hk₁ hp₁ h₁ ↦ H.2.2 k₁ p₁ hk₁ hp₁
    (h₁.trans hC (hk₁.mono hs) (hk.mono hs) (H.1.mono hs) hle)⟩

/-- The content of a tail born at `σ` is a thread. -/
theorem thread_of (hZ : σ ∈ F.Z) {B : ZFSet.{u}} (h : InH C (insert σ σ) (F.elt σ B)) :
    F.IsThread C σ B := by
  rcases inH_succ.mp h with h | h
  · exact (hC.ne_elt hσ h B rfl).elim
  · obtain ⟨B', he, ⟨-, hB⟩ | ⟨h, -⟩⟩ := (hC.born σ hσ _).mp h
    · obtain ⟨-, rfl⟩ := elt_inj.mp he
      exact hB
    · exact (h hZ).elim

/-- Views are closed under stronger conditions. -/
theorem Vw.down (he : InH C (insert σ σ) e)
    (heB : ∀ B, e = F.elt σ B → F.IsThread C σ B) (H : F.Vw C σ e q θ k p) (hθ : F.Cut σ θ)
    (hk : InH C θ k') (hp : F.Pre σ p') (hle : F.LE C k' p' k p) : F.Vw C σ e q θ k' p' := by
  refine ⟨hk, hp, hle.1.trans H.le, ?_⟩
  have hs := (hθ.subset hσ).trans (insert_subset_κ hσ)
  rcases H.inV with ⟨B, rfl, hB⟩ | ⟨h₁, h₂⟩
  · exact .inl ⟨B, rfl, (heB B rfl).down _ _ _ _ _ hB hk hp hle.1 hle.2⟩
  · refine .inr ⟨h₁, (LE.trans hC (hk.mono hs) (H.tail.mono hs) (he.mono (insert_subset_κ hσ)) hle
      ⟨F.P.le_refl p H.pre.1, h₂⟩).2⟩

/-- **Views at late cuts.** At all sufficiently late cuts, the members of the view of a condition
are compatible with it, and each condition above an extension of it is above a member of the
view. -/
theorem exists_views (hZ : σ ∈ F.Z) (he : InH C (insert σ σ) e) (hq : F.Pre σ q) :
    ∃ ν ∈ σ, ∀ θ, F.Cut σ θ → ν ∈ θ →
      (∀ k p, F.Vw C σ e q θ k p → ∃ h' q', InH C (insert σ σ) h' ∧ F.Pre σ q' ∧
        F.LE C h' q' e q ∧ F.LE C h' q' k p) ∧
      ∀ h' q' g r, InH C (insert σ σ) h' → F.Pre σ q' → InH C θ g → F.Pre σ r →
        F.LE C h' q' e q → F.LE C h' q' g r → ∃ k p, F.Vw C σ e q θ k p ∧ F.LE C k p g r := by
  have hσo := F.κ_ord.mem hσ
  have hO := orders_κ hC
  have hs := insert_subset_κ hσ
  rcases inH_succ.mp he with heσ | heb
  · obtain ⟨θ₀, hθ₀, heθ₀⟩ := heσ.exists_cut hσ hZ
    refine ⟨θ₀, hθ₀.1, fun θ hθ hθ₀θ ↦ ⟨fun k p H ↦ ?_, fun h' q' g r hh' hq' hg hr h₁ h₂ ↦ ?_⟩⟩
    · exact ⟨k, p, H.tail.mono (hθ.subset hσ), H.pre, ⟨H.le, (inV_old hC hσ heσ).mp H.inV⟩,
        LE.refl hC ((H.tail.mono (hθ.subset hσ)).mono hs) H.pre.1⟩
    · obtain ⟨k, p, hk, h₃, h₄⟩ := exists_rd hC hσ hθ hh' hq'
        (heθ₀.mono ((hσo.mem hθ.1).isTransitive _ hθ₀θ)) hg hq hr h₁ h₂
      exact ⟨k, p, ⟨hk.1, hk.2.1, h₃.1, (inV_old hC hσ heσ).mpr h₃.2⟩, h₄⟩
  · obtain ⟨B, rfl, ⟨-, hB⟩ | ⟨h, -⟩⟩ := (hC.born σ hσ _).mp heb
    swap
    · exact (h hZ).elim
    obtain ⟨θ₀, hθ₀, hf⟩ := hB.full
    obtain ⟨θ₁, hθ₁, hback⟩ := hB.back
    obtain ⟨ν, hν, h₁, h₂⟩ := exists_bound hσo hθ₀.1 hθ₁.1
    refine ⟨insert ν ν, (F.limit σ hZ).2 ν hν, fun θ hθ hνθ ↦ ?_⟩
    have hθo := hσo.mem hθ.1
    have hνθ' : ν ∈ θ := hθo.isTransitive _ hνθ (ZFSet.mem_insert _ _)
    have hνs := hθo.isTransitive _ hνθ'
    have hθ₀θ : θ₀ ∈ θ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hσo.mem hθ₀.1) hθo with h | h | h
      · exact h
      · exact (ZFSet.mem_irrefl _ (h₁ (h ▸ hνθ'))).elim
      · exact (ZFSet.mem_irrefl _ (h₁ ((hσo.mem hθ₀.1).isTransitive _ h hνθ'))).elim
    have hinV {θ k p : ZFSet.{u}} (h : F.InV C σ (F.elt σ B) θ k p) :
        ZFSet.pair θ (ZFSet.pair k p) ∈ B := by
      rcases h with ⟨D', he, h⟩ | ⟨h, -⟩
      · obtain ⟨-, rfl⟩ := elt_inj.mp he
        exact h
      · exact (h B rfl).elim
    refine ⟨fun k p H ↦ ?_, fun h' q' g r hh' hq' hg hr h₃ h₄ ↦ ?_⟩
    · have hfθ := hB.full_mono hθ hθ₀θ hf
      obtain ⟨B₂, hB₂, h₃, h₄⟩ := hB.exists_below hC hσ hZ hθ hfθ (hinV H.inV)
        fun ν ν' hν hν' hνν' h q k r k' r' hh hq hk hk' ↦ hC.exists_reduct
          (((hσo.isTransitive _ hν'.1)).trans (F.κ_ord.isTransitive _ hσ)) (hσo.mem hν'.1)
            ((hσo.mem hν'.1).isTransitive _ hνν') (hσo.mem hν.1) hν.2.1 hν.2.2 hh hq hk hk'
      have hkσ := H.tail.mono (hσo.isTransitive _ hθ.1)
      exact ⟨F.elt σ B₂, p, inH_succ.mpr (.inr ((hC.born σ hσ _).mpr ⟨B₂, rfl, .inl ⟨hZ, hB₂⟩⟩)),
        H.pre, ⟨H.le, h₃⟩, F.P.le_refl p H.pre.1, h₄ k hkσ
          (hO.refl k (hkσ.mono (F.κ_ord.isTransitive _ hσ)) p H.pre.1)⟩
    · obtain ⟨μ, hμ, H⟩ := hC.exists_late_reduct hσ hZ hh' hB hq'.1 h₃.2
      obtain ⟨ζ, hζ, h₅, h₆⟩ := exists_bound hσo hμ hθ.1
      obtain ⟨θ', hθ', hζθ'⟩ := exists_cut hσ hZ ((F.limit σ hZ).2 ζ hζ)
      have hθ'o := hσo.mem hθ'.1
      have hζ' : ζ ∈ θ' := hθ'o.isTransitive _ hζθ' (ZFSet.mem_insert _ _)
      have hlt {x : ZFSet.{u}} (hx : x ∈ σ) (hxζ : x ⊆ ζ) : x ∈ θ' := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hσo.mem hx) hθ'o with h | h | h
        · exact h
        · exact (ZFSet.mem_irrefl _ (hxζ (h ▸ hζ'))).elim
        · exact (ZFSet.mem_irrefl _ (hxζ ((hσo.mem hx).isTransitive _ h hζ'))).elim
      have hθθ' := hlt hθ.1 h₆
      obtain ⟨k, p, hkp, hred⟩ := H θ' hθ' (hlt hμ h₅)
      obtain ⟨-, hk, hp⟩ := hB.pair hkp
      have hsθ' := (hθ'.subset hσ)
      obtain ⟨h₇, q₇, hh₇, h₈, h₉⟩ := hred k p hk hp (LE.refl hC ((hk.mono hsθ').mono hs) hp.1)
      have hgθ' := hg.mono (hθ'o.isTransitive _ hθθ')
      have h₁₀ : F.LE C h₇ q₇ g q' := ⟨h₈.1, (h₈.trans hC (hh₇.mono hs) (hh'.mono hs)
        ((hgθ'.mono hsθ').mono hs) h₄).2⟩
      obtain ⟨k₁, p₁, hk₁, h₁₁, h₁₂⟩ := exists_rd hC hσ hθ' hh₇ (pre_restrict hσ h₈.1.mem_left) hk
        hgθ' hp hq' (h₉.pre hC hσ hh₇ (hk.mono hsθ') hp) (h₁₀.pre hC hσ hh₇ (hgθ'.mono hsθ') hq')
      have hm := hB.down _ _ _ _ _ hkp hk₁.1 hk₁.2.1 h₁₁.1 h₁₁.2
      obtain ⟨k₂, p₂, hm₂, h₁₃, h₁₄⟩ := hback θ θ' hθ (h₂.trans hνs) hθθ' g q' k₁ p₁ hg hq' hm
        h₁₂.1 h₁₂.2
      obtain ⟨-, hk₂, hp₂⟩ := hB.pair hm₂
      exact ⟨k₂, p₂, ⟨hk₂, hp₂, h₁₃.trans h₃.1, .inl ⟨B, rfl, hm₂⟩⟩, h₁₃.trans h₄.1, h₁₄⟩

end Frame

end TopologyByExample.Forcing.EightModels.Mixed
