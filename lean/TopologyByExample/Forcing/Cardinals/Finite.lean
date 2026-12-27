/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Countable

/-!
# Finite sets in a model

Finite sets of a transitive model: subsets, unions, images and one-point extensions, and induction
on finite sets.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem isFiniteIn_empty : IsFiniteIn M ∅ :=
  ⟨0, hasBijectionIn_refl (TransitiveModel.empty_mem M)⟩

theorem hasBijectionIn_insert_of_notMem {k : ℕ} {s x : ZFSet.{u}}
    (_hs : s ∈ M) (hx : x ∈ M) (hxns : x ∉ s) (hbij : HasBijectionIn M (zfNat.{u} k) s) :
    HasBijectionIn M (zfNat.{u} (k + 1)) (insert x s) := by
  obtain ⟨f, hfM, hfI, hfS⟩ := hbij
  have hkM : zfNat.{u} k ∈ M :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega k)
  let g := insert (ZFSet.pair (zfNat.{u} k) x) f
  have hgM : g ∈ M := TransitiveModel.insert_mem (TransitiveModel.pair_mem hkM hx) hfM
  have hfunc : ZFSet.IsFunc (zfNat.{u} (k + 1)) (insert x s) g := by
    refine ⟨fun p hp => ?_, fun a ha => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hp with rfl | hpf
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
      · obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfI.1.1 hpf)
        exact ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.mem_insert_iff.mpr (Or.inr hi), ZFSet.mem_insert_iff.mpr (Or.inr hy)⟩
    · rcases ZFSet.mem_insert_iff.mp ha with rfl | hak
      · refine ⟨x, ZFSet.mem_insert _ _, fun y hy => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy with hp | hpf
        · exact (ZFSet.pair_inj.mp hp).2
        · exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hfI.1.1 hpf)).1).elim
      · obtain ⟨y, hay, hyuniq⟩ := hfI.1.2 a hak
        refine ⟨y, ZFSet.mem_insert_iff.mpr (Or.inr hay), fun y' hy' => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy' with hp | hpf
        · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp hp).1 ▸ hak)).elim
        · exact hyuniq y' hpf
  refine ⟨g, hgM, ⟨hfunc, fun a₁ _ a₂ _ y _ h₁ h₂ => ?_⟩, hfunc, fun y hy => ?_⟩
  · rcases ZFSet.mem_insert_iff.mp h₁ with hp₁ | hf₁ <;>
      rcases ZFSet.mem_insert_iff.mp h₂ with hp₂ | hf₂
    · exact (ZFSet.pair_inj.mp hp₁).1.trans (ZFSet.pair_inj.mp hp₂).1.symm
    · have hys : y ∈ s := (ZFSet.pair_mem_prod.mp (hfI.1.1 hf₂)).2
      exact (hxns ((ZFSet.pair_inj.mp hp₁).2 ▸ hys)).elim
    · have hys : y ∈ s := (ZFSet.pair_mem_prod.mp (hfI.1.1 hf₁)).2
      exact (hxns ((ZFSet.pair_inj.mp hp₂).2 ▸ hys)).elim
    · have ha₁ := (ZFSet.pair_mem_prod.mp (hfI.1.1 hf₁)).1
      have ha₂ := (ZFSet.pair_mem_prod.mp (hfI.1.1 hf₂)).1
      have hys := (ZFSet.pair_mem_prod.mp (hfI.1.1 hf₁)).2
      exact hfI.2 a₁ ha₁ a₂ ha₂ y hys hf₁ hf₂
  · rcases ZFSet.mem_insert_iff.mp hy with rfl | hys
    · exact ⟨zfNat.{u} k, ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
    · obtain ⟨a, hak, hay⟩ := hfS.2 y hys
      exact ⟨a, ZFSet.mem_insert_iff.mpr (Or.inr hak), ZFSet.mem_insert_iff.mpr (Or.inr hay)⟩

theorem hasBijectionIn_sdiff_singleton {k : ℕ} {s x : ZFSet.{u}}
    (hs : s ∈ M) (hx : x ∈ s) (hbij : HasBijectionIn M (zfNat.{u} (k + 1)) s) :
    HasBijectionIn M (zfNat.{u} k) (s \ {x}) := by
  obtain ⟨f, hfM, hfI, hfS⟩ := hbij
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hxM : x ∈ M := hTrans hs hx
  have hkM : zfNat.{u} k ∈ M := hTrans TransitiveModel.omega_mem (zfNat_mem_omega k)
  have hs'M : s \ {x} ∈ M := TransitiveModel.sdiff_mem hs (TransitiveModel.singleton_mem hxM)
  obtain ⟨j, hjk1, hjx⟩ := hfS.2 x hx
  have hjM : j ∈ M := hTrans (hTrans TransitiveModel.omega_mem (zfNat_mem_omega (k + 1))) hjk1
  obtain ⟨y, hky, _⟩ := hfI.1.2 (zfNat.{u} k) (ZFSet.mem_insert _ _)
  have hyM : y ∈ M := hTrans hs (ZFSet.pair_mem_prod.mp (hfI.1.1 hky)).2
  have hfn := isFunction_of_isFunc hfI.1
  -- Map `i ∈ zfNat k`: if `i = j` send to `y = f(k)`, else send to `f(i)`.
  let g := ZFSet.sep (fun p => ∃ i ∈ zfNat.{u} k, ∃ w ∈ s \ {x}, p = ZFSet.pair i w ∧
      ((i = j ∧ w = y) ∨ (i ≠ j ∧ ZFSet.pair i w ∈ f))) (ZFSet.prod (zfNat.{u} k) (s \ {x}))
  have hgM : g ∈ M := by
    have hP : Definable1 M (fun p => ∃ i ∈ zfNat.{u} k, ∃ w ∈ s \ {x}, p = ZFSet.pair i w ∧
        ((i = j ∧ w = y) ∨ (i ≠ j ∧ ZFSet.pair i w ∈ f))) :=
      ((Delta0Pred.bex_const hTrans hkM
        (Delta0Pred.bex_const hTrans hs'M
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            ((((Delta0Pred.eq hNe 2 0).spec hjM).and ((Delta0Pred.eq hNe 1 0).spec hyM)).or
              (((Delta0Pred.eq hNe 2 0).spec hjM).not.and
                (Delta0Pred.pair_mem_const hTrans hNe hfM 1 0)))))).toDefinable).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hkM hs'M)
  have hgmem : ∀ i w, ZFSet.pair i w ∈ g ↔ i ∈ zfNat.{u} k ∧ w ∈ s \ {x} ∧
      ((i = j ∧ w = y) ∨ (i ≠ j ∧ ZFSet.pair i w ∈ f)) := by
    intro i w
    simp only [g, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hi, hw⟩, i', _, w', _, hp, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨hi, hw, h⟩
    · rintro ⟨hi, hw, h⟩; exact ⟨⟨hi, hw⟩, i, hi, w, hw, rfl, h⟩
  have hys' : j ≠ zfNat.{u} k → y ∈ s \ {x} := by
    intro hjne
    refine ZFSet.mem_sdiff.mpr ⟨(ZFSet.pair_mem_prod.mp (hfI.1.1 hky)).2, fun hyx => ?_⟩
    rw [ZFSet.mem_singleton] at hyx
    exact hjne (hfI.2 j hjk1 (zfNat.{u} k) (ZFSet.mem_insert _ _) x hx hjx (hyx ▸ hky))
  have hfunc : ZFSet.IsFunc (zfNat.{u} k) (s \ {x}) g := by
    refine ⟨ZFSet.sep_subset, fun i hi => ?_⟩
    by_cases hij : i = j
    · subst hij
      have hjne : i ≠ zfNat.{u} k := fun heq => ZFSet.mem_irrefl _ (heq ▸ hi)
      refine ⟨y, (hgmem _ _).mpr ⟨hi, hys' hjne, Or.inl ⟨rfl, rfl⟩⟩, fun w hw => ?_⟩
      obtain ⟨_, _, ⟨_, rfl⟩ | ⟨hne, _⟩⟩ := (hgmem _ _).mp hw
      · rfl
      · exact (hne rfl).elim
    · obtain ⟨w, hiw, hwuniq⟩ := hfI.1.2 i (ZFSet.mem_insert_iff.mpr (Or.inr hi))
      have hws' : w ∈ s \ {x} := by
        refine ZFSet.mem_sdiff.mpr ⟨(ZFSet.pair_mem_prod.mp (hfI.1.1 hiw)).2, fun hwx => ?_⟩
        rw [ZFSet.mem_singleton] at hwx
        exact hij (hfI.2 i (ZFSet.mem_insert_iff.mpr (Or.inr hi)) j hjk1 x hx (hwx ▸ hiw) hjx)
      refine ⟨w, (hgmem _ _).mpr ⟨hi, hws', Or.inr ⟨hij, hiw⟩⟩, fun w' hw' => ?_⟩
      obtain ⟨_, _, ⟨heq, _⟩ | ⟨_, hiw'⟩⟩ := (hgmem _ _).mp hw'
      · exact (hij heq).elim
      · exact hwuniq w' hiw'
  refine ⟨g, hgM, ⟨hfunc, fun i₁ hi₁ i₂ hi₂ w hw h₁ h₂ => ?_⟩, hfunc, fun w hw => ?_⟩
  · have hws : w ∈ s := (ZFSet.mem_sdiff.mp hw).1
    obtain ⟨_, _, ⟨rfl, hyw₁⟩ | ⟨hne₁, hf₁⟩⟩ := (hgmem _ _).mp h₁ <;>
      obtain ⟨_, _, ⟨rfl, hyw₂⟩ | ⟨hne₂, hf₂⟩⟩ := (hgmem _ _).mp h₂
    · rfl
    · have := hfI.2 (zfNat.{u} k) (ZFSet.mem_insert _ _) i₂
        (ZFSet.mem_insert_iff.mpr (Or.inr hi₂)) w hws (hyw₁ ▸ hky) hf₂
      exact (ZFSet.mem_irrefl _ (this ▸ hi₂)).elim
    · have := hfI.2 i₁ (ZFSet.mem_insert_iff.mpr (Or.inr hi₁)) (zfNat.{u} k)
        (ZFSet.mem_insert _ _) w hws hf₁ (hyw₂ ▸ hky)
      exact (ZFSet.mem_irrefl _ (this.symm ▸ hi₁)).elim
    · exact hfI.2 i₁ (ZFSet.mem_insert_iff.mpr (Or.inr hi₁)) i₂
        (ZFSet.mem_insert_iff.mpr (Or.inr hi₂)) w hws hf₁ hf₂
  · obtain ⟨hws, hwx⟩ := ZFSet.mem_sdiff.mp hw
    rw [ZFSet.mem_singleton] at hwx
    obtain ⟨i, hik1, hiw⟩ := hfS.2 w hws
    have hij : i ≠ j := fun heq => hwx (hfn.2 i w x hiw (heq ▸ hjx))
    rcases ZFSet.mem_insert_iff.mp hik1 with rfl | hik
    · have hwy : w = y := hfn.2 (zfNat.{u} k) w y hiw hky
      subst hwy
      have hjk : j ∈ zfNat.{u} k := by
        rcases ZFSet.mem_insert_iff.mp hjk1 with heq | h
        · exact (hij heq.symm).elim
        · exact h
      exact ⟨j, hjk, (hgmem _ _).mpr ⟨hjk, hw, Or.inl ⟨rfl, rfl⟩⟩⟩
    · exact ⟨i, hik, (hgmem _ _).mpr ⟨hik, hw, Or.inr ⟨hij, hiw⟩⟩⟩

theorem isFiniteIn_insert {x a : ZFSet.{u}} (hx : x ∈ M) (ha : a ∈ M)
    (hfin : IsFiniteIn M a) : IsFiniteIn M (insert x a) := by
  by_cases hxa : x ∈ a
  · have : insert x a = a := by ext z; simp [ZFSet.mem_insert_iff]; aesop
    rwa [this]
  · obtain ⟨k, hbij⟩ := hfin
    exact ⟨k + 1, hasBijectionIn_insert_of_notMem ha hx hxa hbij⟩

theorem isFiniteIn_of_subset {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hsub : a ⊆ b) (hfin : IsFiniteIn M b) : IsFiniteIn M a := by
  obtain ⟨n, hbij⟩ := hfin
  induction n generalizing a b with
  | zero =>
    have hb0 : b = ∅ := by
      ext y; simp only [ZFSet.notMem_empty, iff_false]
      intro hy
      obtain ⟨_, _, _, hfS⟩ := hbij
      obtain ⟨x, hx, _⟩ := hfS.2 y hy
      exact ZFSet.notMem_empty _ hx
    have ha0 : a = ∅ := by
      ext y; simp only [ZFSet.notMem_empty, iff_false]
      exact fun hy => ZFSet.notMem_empty _ (hb0 ▸ hsub hy)
    rw [ha0]; exact isFiniteIn_empty
  | succ k ih =>
    rcases ZFSet.eq_empty_or_nonempty a with rfl | ⟨x, hxa⟩
    · exact isFiniteIn_empty
    · have hxb : x ∈ b := hsub hxa
      have hxM : x ∈ M := TransitiveModel.trans ha hxa
      have ha'M : a \ {x} ∈ M := TransitiveModel.sdiff_mem ha (TransitiveModel.singleton_mem hxM)
      have hb'M : b \ {x} ∈ M := TransitiveModel.sdiff_mem hb (TransitiveModel.singleton_mem hxM)
      have hsub' : a \ {x} ⊆ b \ {x} := fun z hz => by
        obtain ⟨hza, hzx⟩ := ZFSet.mem_sdiff.mp hz
        exact ZFSet.mem_sdiff.mpr ⟨hsub hza, hzx⟩
      have hfin' := ih ha'M hb'M hsub' (hasBijectionIn_sdiff_singleton hb hxb hbij)
      have heq : a = insert x (a \ {x}) := by
        ext z
        rw [ZFSet.mem_insert_iff, ZFSet.mem_sdiff, ZFSet.mem_singleton]
        exact ⟨fun hz => by
            by_cases h : z = x
            · exact Or.inl h
            · exact Or.inr ⟨hz, h⟩,
          fun h => h.elim (· ▸ hxa) And.left⟩
      rw [heq]
      exact isFiniteIn_insert hxM ha'M hfin'

theorem isFiniteIn_union {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hfa : IsFiniteIn M a) (hfb : IsFiniteIn M b) : IsFiniteIn M (a ∪ b) := by
  obtain ⟨n, hbij⟩ := hfb
  induction n generalizing b with
  | zero =>
    have hb0 : b = ∅ := by
      ext y; simp only [ZFSet.notMem_empty, iff_false]
      intro hy; obtain ⟨_, _, _, hfS⟩ := hbij
      obtain ⟨x, hx, _⟩ := hfS.2 y hy; exact ZFSet.notMem_empty _ hx
    have : a ∪ ∅ = a := by ext z; simp only [ZFSet.mem_union, ZFSet.notMem_empty, or_false]
    rw [hb0, this]; exact hfa
  | succ k ih =>
    obtain ⟨f, hfM, hfI, hfS⟩ := hbij
    obtain ⟨x, hkx, _⟩ := hfS.1.2 (zfNat.{u} k) (ZFSet.mem_insert _ _)
    have hxb : x ∈ b := (ZFSet.pair_mem_prod.mp (hfS.1.1 hkx)).2
    have hxM : x ∈ M := TransitiveModel.trans hb hxb
    have hb'M : b \ {x} ∈ M := TransitiveModel.sdiff_mem hb (TransitiveModel.singleton_mem hxM)
    have hfin' := ih hb'M (hasBijectionIn_sdiff_singleton hb hxb ⟨f, hfM, hfI, hfS⟩)
    have heq : a ∪ b = insert x (a ∪ (b \ {x})) := by
      ext z
      rw [ZFSet.mem_union, ZFSet.mem_insert_iff, ZFSet.mem_union, ZFSet.mem_sdiff,
        ZFSet.mem_singleton]
      by_cases hzx : z = x
      · subst hzx; exact ⟨fun _ => Or.inl rfl, fun _ => Or.inr hxb⟩
      · simp only [hzx, not_false_eq_true, and_true, false_or]
    rw [heq]
    exact isFiniteIn_insert hxM (TransitiveModel.union_mem ha hb'M) hfin'

theorem definable1_isCountableIn : Definable1 M (IsCountableIn M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hD : DefinablePred M (fun ρ => ∃ f ∈ M, IsInjection (ρ 0) ZFSet.omega f) :=
    DefinablePred.ex ((Delta0Pred.isInjection hTrans hNe 2 0 1).spec hW).toDefinable
  exact hD.of_iff fun _ _ => Iff.rfl

theorem definable1_isFiniteIn : Definable1 M (IsFiniteIn M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hD : DefinablePred M (fun ρ =>
      ∃ n ∈ ZFSet.omega, ∃ f ∈ M, IsBijection n (ρ 0) f) :=
    DefinablePred.bex_const hTrans hW
      (DefinablePred.ex (Delta0Pred.isBijection hTrans hNe 1 2 0).toDefinable)
  refine hD.of_iff fun ρ _ => ?_
  unfold IsFiniteIn HasBijectionIn
  constructor
  · rintro ⟨n, hn, f, hfM, hbij⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨k, f, hfM, hbij⟩
  · rintro ⟨k, f, hfM, hbij⟩
    exact ⟨zfNat.{u} k, zfNat_mem_omega k, f, hfM, hbij⟩

omit [TransitiveModel M] in
/-- Every finite subset `d` of a limit ordinal `α` is bounded below `α`. -/
theorem exists_bound_finite_subset_limit {α d : ZFSet.{u}}
    (hαOrd : ZFSet.IsOrdinal α) (hαNe : α ≠ ∅) (hαLim : ∀ β ∈ α, insert β β ∈ α)
    (hdSub : d ⊆ α) (hdFin : IsFiniteIn M d) : ∃ β ∈ α, d ⊆ β := by
  obtain ⟨n, f, _, hfBij⟩ := hdFin
  have h0α : (∅ : ZFSet.{u}) ∈ α := by
    rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hαOrd with h | h | h
    · exact h
    · exact (hαNe h.symm).elim
    · exact (ZFSet.notMem_empty _ h).elim
  have hAux : ∀ k ≤ n, ∃ β ∈ α, ∀ j < k, apply f (zfNat.{u} j) ∈ β := by
    intro k; induction k with
    | zero => intro _; exact ⟨∅, h0α, fun _ hj => (Nat.not_lt_zero _ hj).elim⟩
    | succ k ih =>
      intro hkn
      obtain ⟨β₁, hβ₁α, hβ₁⟩ := ih (Nat.le_of_succ_le hkn)
      have hkMem : zfNat.{u} k ∈ zfNat.{u} n := zfNat_mem_iff.mpr hkn
      have hkf := pair_apply_mem (isFunction_of_isFunc hfBij.1.1)
        ((dom_eq_of_isFunc hfBij.1.1).symm ▸ hkMem)
      have hγα : apply f (zfNat.{u} k) ∈ α := hdSub (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hkf)).2
      have hγIns : insert (apply f (zfNat.{u} k)) (apply f (zfNat.{u} k)) ∈ α := hαLim _ hγα
      rcases ZFSet.IsOrdinal.mem_trichotomous (hαOrd.mem hβ₁α) (hαOrd.mem hγIns) with
        hlt | heq | hgt
      · refine ⟨insert (apply f (zfNat.{u} k)) (apply f (zfNat.{u} k)), hγIns, fun j hj => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hjk | rfl
        · exact (hαOrd.mem hγIns).isTransitive _ hlt (hβ₁ j hjk)
        · exact ZFSet.mem_insert _ _
      · refine ⟨β₁, hβ₁α, fun j hj => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hjk | rfl
        · exact hβ₁ j hjk
        · rw [heq]; exact ZFSet.mem_insert _ _
      · refine ⟨β₁, hβ₁α, fun j hj => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hjk | rfl
        · exact hβ₁ j hjk
        · exact (hαOrd.mem hβ₁α).isTransitive _ hgt (ZFSet.mem_insert _ _)
  obtain ⟨β, hβα, hβ⟩ := hAux n le_rfl
  refine ⟨β, hβα, fun x hx => ?_⟩
  obtain ⟨k, hk, hkx⟩ := hfBij.2.2 x hx
  have hkEx : ∃ j < n, k = zfNat.{u} j := by
    clear hkx hβ hAux hfBij
    induction n with
    | zero => exact (ZFSet.notMem_empty k hk).elim
    | succ m ihm =>
      rcases ZFSet.mem_insert_iff.mp hk with rfl | hkm
      · exact ⟨m, Nat.lt_succ_self m, rfl⟩
      · obtain ⟨j, hjm, rfl⟩ := ihm hkm; exact ⟨j, Nat.lt_succ_of_lt hjm, rfl⟩
  obtain ⟨j, hjn, rfl⟩ := hkEx
  rw [← apply_eq_of_mem (isFunction_of_isFunc hfBij.1.1) hkx]
  exact hβ j hjn

end TopologyByExample.Forcing
