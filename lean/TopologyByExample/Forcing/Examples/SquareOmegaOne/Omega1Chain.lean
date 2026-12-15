/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SquareOmegaOne.ChainStep

/-!
# The `ω₁`-chain builder

Below any condition `p` of `sqPoset M`, and for any definable property `Good ξ y` of a stage `ξ`
and a condition `y` that every condition above `p` can be extended to satisfy, there is a
descending `ω₁`-chain `c` in `M` of conditions below `p` with `Good ξ (c ξ)` for every `ξ`, with
strictly increasing tops and with the set of earlier tops recorded at each nonzero limit stage. The
chain is in the form `BoundData`, so the canonical bound applies to all of it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section Omega1Chain

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The step of the chain builder from a base condition `b` that dominates all earlier values. -/
theorem chainStep_of_base {p ξ r b y : ZFSet.{u}} {Good : ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : ZFSet.IsFunc ξ (sqCondSet M) r) (hb : IsSqCond M b) (hbM : b ∈ M) (hpb : p ⊆ b)
    (hearlier : ∀ η ∈ ξ, apply r η ⊆ b ∧ sqTop (apply r η) ∈ zfSucc (sqTop b))
    (hlimc : IsLimitOrdinal ξ → LimClause M ξ r b)
    (hy : IsSqCond M y) (hyb : sqExt b ⊆ y) (hgood : Good ξ y) :
    ChainStep M p Good ξ r y := by
  obtain ⟨_, hextM, hbext, hexttop⟩ := isSqCond_sqExt hb hbM
  refine ⟨hy, hpb.trans (hbext.trans hyb), fun η hη v _ hv => ?_, fun hl T hT htop S hS hU => ?_,
    hgood⟩
  · have hvv : v = apply r η := (apply_eq_of_mem (isFunction_of_isFunc hr) hv).symm
    subst hvv
    have hcond := (chain_cond hr hη).2
    refine ⟨(hearlier η hη).1.trans (hbext.trans hyb), fun x _ hx z _ hz => ?_⟩
    rw [(topRel_iff hcond).mp hx, (topRel_iff hy).mp hz]
    have h1 := (hearlier η hη).2
    rw [← hexttop] at h1
    exact (isSqCond_sqExt hb hbM).1.top_subset_of_subset hy hyb h1
  · exact hyb (hbext (hlimc hl T hT htop S hS hU))

theorem omega1_subset_aleph2 : aleph1In M ⊆ aleph2In M :=
  (isOrdinal_aleph2In (M := M)).isTransitive _ aleph1In_mem_aleph2In

/-- **The `ω₁`-chain builder.** -/
theorem exists_omega1_chain {p : ZFSet.{u}} (hp : p ∈ sqCondSet M)
    {Good : ZFSet.{u} → ZFSet.{u} → Prop} (hGoodDef : Definable2 M Good)
    (hGoodEx : ∀ ξ ∈ aleph1In M, ∀ y₀ ∈ sqCondSet M, p ⊆ y₀ →
      ∃ y ∈ sqCondSet M, y₀ ⊆ y ∧ Good ξ y) :
    ∃ c t : ZFSet.{u}, BoundData M (aleph1In M) c t ∧ (∀ ξ ∈ aleph1In M, p ⊆ apply c ξ) ∧
      ∀ ξ ∈ aleph1In M, Good ξ (apply c ξ) := by
  have hpM : p ∈ M := (mem_sqCondSet_iff.mp hp).1
  have hpC : IsSqCond M p := (mem_sqCondSet_iff.mp hp).2
  have hStepDef := definable3_chainStep hpM hGoodDef
  have hω₁M : aleph1In M ∈ M := aleph1In_mem
  have hStepEx : ∀ ξ ∈ aleph1In M, ∀ r ∈ M, ZFSet.IsFunc ξ (sqCondSet M) r →
      (∀ β ∈ ξ, ChainStep M p Good β (restrict r β) (apply r β)) →
      ∃ y ∈ sqCondSet M, ChainStep M p Good ξ r y := by
    intro ξ hξ r hrM hr hprev
    have hξo : ZFSet.IsOrdinal ξ := (isOrdinal_aleph1In (M := M)).mem hξ
    have hξω₂ : ξ ∈ aleph2In M := omega1_subset_aleph2 hξ
    -- the base conditions lie above `p`
    have hpr : ∀ η ∈ ξ, p ⊆ apply r η := fun η hη => (hprev η hη).2.1
    -- extend a base condition `b` by a good condition
    have key : ∀ b, IsSqCond M b → b ∈ M → p ⊆ b →
        (∀ η ∈ ξ, apply r η ⊆ b ∧ sqTop (apply r η) ∈ zfSucc (sqTop b)) →
        (IsLimitOrdinal ξ → LimClause M ξ r b) →
        ∃ y ∈ sqCondSet M, ChainStep M p Good ξ r y := by
      intro b hb hbM hpb hear hlimc
      obtain ⟨hbe, hbeM, hbsub, _⟩ := isSqCond_sqExt hb hbM
      obtain ⟨y, hy, hby, hgood⟩ := hGoodEx ξ hξ (sqExt b) (mem_sqCondSet_iff.mpr ⟨hbeM, hbe⟩)
        (hpb.trans hbsub)
      exact ⟨y, hy, chainStep_of_base hr hb hbM hpb hear hlimc (mem_sqCondSet_iff.mp hy).2 hby
        hgood⟩
    rcases ordinal_cases hξo with h0 | ⟨η₀, hs⟩ | hl
    · refine key p hpC hpM (fun _ h => h) (fun η hη => ?_) (fun hl => ?_)
      · rw [h0] at hη; exact (ZFSet.notMem_empty _ hη).elim
      · exact (hl.2.1 h0).elim
    · have hη₀ : η₀ ∈ ξ := by rw [hs]; exact mem_zfSucc_self _
      obtain ⟨hbM, hbC⟩ := chain_cond hr hη₀
      refine key (apply r η₀) hbC hbM (hpr η₀ hη₀) (fun η hη => ?_) (fun hl => ?_)
      · rw [hs, mem_zfSucc] at hη
        rcases hη with rfl | hη
        · exact ⟨fun _ h => h, mem_zfSucc_self _⟩
        · have hηξ : η ∈ ξ := by rw [hs]; exact mem_zfSucc.mpr (Or.inr hη)
          obtain ⟨h1, h2⟩ := ChainStep.earlier hr hprev hηξ hη₀ hη
          exact ⟨h1, mem_zfSucc.mpr (Or.inr h2)⟩
      · have h := hl.2.2 η₀ hη₀
        rw [hs] at h
        exact (ZFSet.mem_irrefl (zfSucc η₀) h).elim
    · obtain ⟨t, D⟩ := exists_boundData hξω₂ hl ((isOrdinal_aleph1In (M := M)).isTransitive _ hξ)
        hrM hr hprev
      have h0ξ : (∅ : ZFSet.{u}) ∈ ξ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hξo with h | h | h
        · exact h
        · exact (hl.2.1 h.symm).elim
        · exact (ZFSet.notMem_empty _ h).elim
      have hsM : ZFSet.sUnion (ran t) ∈ M := TransitiveModel.sUnion_mem (ran_mem D.t_mem)
      refine key (BoundData.boundCond r t) D.bound_isSqCond D.bound_mem
        ((hpr ∅ h0ξ).trans (D.cond_subset_bound h0ξ)) (fun η hη => ?_)
        (fun _ T hT htop S hS hU => ?_)
      · refine ⟨D.cond_subset_bound hη, ?_⟩
        rw [D.bound_top, ← D.t_eq η hη]
        exact mem_zfSucc.mpr (Or.inr (D.t_mem_sup hη))
      · have hFr := isFunction_of_isFunc hr
        have hTeq : T = ran t := by
          ext x
          constructor
          · intro hx
            obtain ⟨η, hη, v, _, hv, hrel⟩ := (htop x (TransitiveModel.trans hT hx)).mp hx
            have hvv : v = apply r η := (apply_eq_of_mem hFr hv).symm
            subst hvv
            exact D.mem_ran_t.mpr ⟨η, hη, by
              rw [D.t_eq η hη]; exact (topRel_iff (chain_cond hr hη).2).mp hrel⟩
          · intro hx
            obtain ⟨η, hη, rfl⟩ := D.mem_ran_t.mp hx
            refine (htop _ (TransitiveModel.trans (ran_mem D.t_mem) hx)).mpr
              ⟨η, hη, apply r η, (chain_cond hr hη).1, pair_apply_mem hFr
                (by rw [dom_eq_of_isFunc hr]; exact hη), ?_⟩
            exact (topRel_iff (chain_cond hr hη).2).mpr (D.t_eq η hη)
        have hSeq : S = ZFSet.sUnion (ran t) := by
          ext z
          constructor
          · intro hz
            have := (hU z (TransitiveModel.trans hS hz)).mp hz
            rw [hTeq] at this
            exact ZFSet.mem_sUnion.mpr this
          · intro hz
            refine (hU z (TransitiveModel.trans hsM hz)).mpr ?_
            rw [hTeq]
            exact ZFSet.mem_sUnion.mp hz
        rw [hTeq, hSeq]
        exact ZFSet.mem_insert _ _
  obtain ⟨c, hcIn, hcStep⟩ := exists_ord_seq_of_step hω₁M (isOrdinal_aleph1In (M := M))
    sqCondSet_mem hp hStepDef hStepEx
  obtain ⟨hcM, hcF⟩ := (TransitiveModel.mem_funsIn hω₁M sqCondSet_mem).mp hcIn
  obtain ⟨t, D⟩ := exists_boundData aleph1In_mem_aleph2In isLimitOrdinal_aleph1In (fun _ h => h)
    hcM hcF hcStep
  exact ⟨c, t, D, fun ξ hξ => (hcStep ξ hξ).2.1, fun ξ hξ => (hcStep ξ hξ).2.2.2.2⟩

end Omega1Chain

end TopologyByExample.Forcing
