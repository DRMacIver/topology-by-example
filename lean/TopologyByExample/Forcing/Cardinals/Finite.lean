/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Countable
import Mathlib.Data.Set.Finite.Range

/-!
# Finite sets in a model

Finite sets of a transitive model: subsets, unions, images and one-point extensions, and induction
on finite sets. A set of the model is finite in the model if and only if it is finite
(`isFiniteIn_of_finite`, `IsFiniteIn.finite`).

This file was written by Gemini (Google's AI model), Codex (OpenAI's AI model) and Claude
(Anthropic's AI model) working under the direction of David R. MacIver. -/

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

/-- Removing the top image `f(k)` from a finite bijection `f : zfNat (k + 1) ↔ S` yields a
bijection `restrict f (zfNat k) : zfNat k ↔ S \ {y₀}` in `M`. -/
theorem isBijection_sdiff_singleton {S f : ZFSet.{u}} {k : ℕ}
    (hSM : S ∈ M) (hfM : f ∈ M) (hfBij : IsBijection (zfNat.{u} (k + 1)) S f) :
    ∃ y₀ ∈ S, S \ {y₀} ∈ M ∧ restrict f (zfNat.{u} k) ∈ M ∧
      IsBijection (zfNat.{u} k) (S \ {y₀}) (restrict f (zfNat.{u} k)) := by
  have hkMem : zfNat.{u} k ∈ zfNat.{u} (k + 1) := ZFSet.mem_insert _ _
  obtain ⟨y₀, hkY₀, _⟩ := hfBij.1.1.2 (zfNat.{u} k) hkMem
  have hy₀S : y₀ ∈ S := (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hkY₀)).2
  let S' := S \ {y₀}
  have hS'M : S' ∈ M := TransitiveModel.sdiff_mem hSM
    (TransitiveModel.singleton_mem (TransitiveModel.trans hSM hy₀S))
  let f' := restrict f (zfNat.{u} k)
  have hf'M : f' ∈ M := restrict_mem hfM
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega k))
  have hf'Sub : f' ⊆ ZFSet.prod (zfNat.{u} k) S' := fun pr hpr => by
    obtain ⟨hprF, i, hi, y, rfl⟩ := mem_restrict.mp hpr
    have hyS := (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hprF)).2
    refine ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_sdiff.mpr ⟨hyS, fun hSing => ?_⟩⟩
    rw [ZFSet.mem_singleton.mp hSing] at hprF
    exact ZFSet.mem_irrefl i (hfBij.1.2 i (ZFSet.mem_insert_of_mem _ hi) (zfNat k) hkMem
      y₀ hy₀S hprF hkY₀ ▸ hi)
  have hf'Func : ZFSet.IsFunc (zfNat.{u} k) S' f' := ⟨hf'Sub, fun i hi => by
    obtain ⟨y, hiy, hu⟩ := hfBij.1.1.2 i (ZFSet.mem_insert_of_mem _ hi)
    exact ⟨y, mem_restrict.mpr ⟨hiy, i, hi, y, rfl⟩, fun y' hy' => hu y' (mem_restrict.mp hy').1⟩⟩
  refine ⟨y₀, hy₀S, hS'M, hf'M, ⟨hf'Func, fun i₁ hi₁ i₂ hi₂ y hy h1 h2 =>
    hfBij.1.2 i₁ (ZFSet.mem_insert_of_mem _ hi₁) i₂ (ZFSet.mem_insert_of_mem _ hi₂) y
      (ZFSet.mem_sdiff.mp hy).1 (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩,
    hf'Func, fun y hy => ?_⟩
  obtain ⟨hyS, hyne⟩ := ZFSet.mem_sdiff.mp hy
  obtain ⟨i, hi, hiy⟩ := hfBij.2.2 y hyS
  rcases ZFSet.mem_insert_iff.mp hi with rfl | hik
  · exact (hyne (ZFSet.mem_singleton.mpr
      ((isFunction_of_isFunc hfBij.1.1).2 (zfNat k) y y₀ hiy hkY₀))).elim
  · exact ⟨i, hik, mem_restrict.mpr ⟨hiy, i, hik, y, rfl⟩⟩

theorem isFiniteIn_insert {x a : ZFSet.{u}} (hx : x ∈ M) (ha : a ∈ M)
    (hfin : IsFiniteIn M a) : IsFiniteIn M (insert x a) := by
  by_cases hxa : x ∈ a
  · have : insert x a = a := by ext z; simp [ZFSet.mem_insert_iff]; aesop
    rwa [this]
  · obtain ⟨k, hbij⟩ := hfin
    exact ⟨k + 1, hasBijectionIn_insert_of_notMem ha hx hxa hbij⟩

omit [TransitiveModel M] in
/-- An internally finite set is finite externally. -/
theorem IsFiniteIn.finite {A : ZFSet.{u}} (ha : IsFiniteIn M A) : {x | x ∈ A}.Finite := by
  obtain ⟨n, f, -, hf⟩ := ha
  let g (i : Fin n) := apply f (zfNat i)
  refine (Set.finite_range g).subset fun x hx ↦ ?_
  obtain ⟨i, hi, hix⟩ := hf.2.2 x hx
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
  exact ⟨⟨m, zfNat_mem_iff.mp hi⟩, apply_eq_of_mem (isFunction_of_isFunc hf.2.1) hix⟩

/-- A finite set of elements of the model is a finite set of the model. -/
theorem exists_isFiniteIn_of_finite {K : Set ZFSet.{u}} (hK : K.Finite) (h : ∀ x ∈ K, x ∈ M) :
    ∃ b ∈ M, IsFiniteIn M b ∧ ∀ x, x ∈ b ↔ x ∈ K := by
  induction K, hK using Set.Finite.induction_on with
  | empty => exact ⟨∅, TransitiveModel.empty_mem M, isFiniteIn_empty, fun x ↦
      ⟨fun h ↦ (ZFSet.notMem_empty x h).elim, fun h ↦ h.elim⟩⟩
  | @insert x K _ _ ih =>
    obtain ⟨b, hb, hf, hi⟩ := ih fun _ hx ↦ h _ (.inr hx)
    refine ⟨insert x b, TransitiveModel.insert_mem (h x (.inl rfl)) hb,
      isFiniteIn_insert (h x (.inl rfl)) hb hf, fun y ↦ ?_⟩
    rw [ZFSet.mem_insert_iff, hi, Set.mem_insert_iff]

/-- An externally finite set of the model is finite in the model. -/
theorem isFiniteIn_of_finite {a : ZFSet.{u}} (ha : a ∈ M) (h : {x | x ∈ a}.Finite) :
    IsFiniteIn M a := by
  obtain ⟨b, -, hf, hi⟩ := exists_isFiniteIn_of_finite h fun x hx ↦ TransitiveModel.trans ha hx
  exact (ZFSet.ext fun x ↦ hi x : b = a) ▸ hf

/-- The image of a finite set by a partial function is finite, formulated for
relations so that no default value needs to be fixed. -/
theorem finite_of_relation {α β : Type*} [Nonempty α] {s : Set α} {t : Set β} (hs : s.Finite)
    (R : α → β → Prop) (h : ∀ x ∈ s, ∀ y z, R x y → R x z → y = z)
    (ht : ∀ y ∈ t, ∃ x ∈ s, R x y) : t.Finite := by
  choose! g hg hg' using ht
  exact hs.of_injOn (f := g) (fun y hy ↦ hg y hy) fun y hy z hz he ↦
    h _ (hg y hy) y z (hg' y hy) (he.symm ▸ hg' z hz)

/-- A function with a finite domain is finite. -/
theorem isFiniteIn_of_isFunction_dom_finite {p : ZFSet.{u}} (hp : p ∈ M) (hf : IsFunction p)
    (hd : IsFiniteIn M (dom p)) : IsFiniteIn M p := by
  refine isFiniteIn_of_finite hp ((hd.finite.image fun x ↦ ZFSet.pair x (apply p x)).subset
    fun z hz ↦ ?_)
  obtain ⟨x, y, rfl⟩ := hf.1 z hz
  exact ⟨x, mem_dom.mpr ⟨y, hz⟩, congrArg _ (apply_eq_of_mem hf hz)⟩

/-- Every natural number is countable. -/
theorem isCountableIn_zfNat (n : ℕ) : IsCountableIn M (zfNat n) :=
  hasInjectionIn_of_subset (TransitiveModel.zfNat_mem n)
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n))

/-- Projection of the domain of a finite relation. -/
theorem finite_dom {A : ZFSet.{u}} (h : Set.Finite {x | x ∈ A}) : Set.Finite {x | x ∈ dom A} := by
  refine finite_of_relation h (fun z a ↦ ∃ b, z = ZFSet.pair a b) ?_ ?_
  · rintro _ _ _ _ ⟨_, rfl⟩ ⟨_, he⟩
    exact (ZFSet.pair_inj.mp he).1
  intro a ha
  obtain ⟨b, hb⟩ := mem_dom.mp ha
  exact ⟨_, hb, b, rfl⟩

theorem isFiniteIn_of_subset {a b : ZFSet.{u}} (ha : a ∈ M) (_ : b ∈ M)
    (hsub : a ⊆ b) (hfin : IsFiniteIn M b) : IsFiniteIn M a :=
  isFiniteIn_of_finite ha (hfin.finite.subset fun _ h ↦ hsub h)

theorem isFiniteIn_union {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hfa : IsFiniteIn M a) (hfb : IsFiniteIn M b) : IsFiniteIn M (a ∪ b) :=
  isFiniteIn_of_finite (TransitiveModel.union_mem ha hb)
    ((hfa.finite.union hfb.finite).subset fun _ h ↦ ZFSet.mem_union.mp h)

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
  have key (K : Set ZFSet.{u}) (hK : K.Finite) : (∀ x ∈ K, x ∈ α) → ∃ β ∈ α, ∀ x ∈ K, x ∈ β := by
    induction K, hK using Set.Finite.induction_on with
    | empty => exact fun _ ↦ have ⟨β, hβ⟩ := (ZFSet.eq_empty_or_nonempty α).resolve_left hαNe
        ⟨β, hβ, fun _ h ↦ h.elim⟩
    | @insert x K _ _ ih =>
      intro h
      obtain ⟨β, hβ, hK⟩ := ih fun y hy ↦ h y (.inr hy)
      have hx := h x (.inl rfl)
      rcases ZFSet.IsOrdinal.mem_trichotomous (hαOrd.mem hx) (hαOrd.mem hβ) with h | rfl | h
      · exact ⟨β, hβ, fun y hy ↦ hy.elim (· ▸ h) (hK y)⟩
      · exact ⟨_, hαLim x hx, fun y hy ↦ hy.elim (· ▸ ZFSet.mem_insert _ _) fun hy ↦
          ZFSet.mem_insert_of_mem _ (hK y hy)⟩
      · exact ⟨_, hαLim x hx, fun y hy ↦ hy.elim (· ▸ ZFSet.mem_insert _ _) fun hy ↦
          ZFSet.mem_insert_of_mem _ ((hαOrd.mem hx).isTransitive _ h (hK y hy))⟩
  exact key _ hdFin.finite fun _ h ↦ hdSub h

/-- The set of finite subsets of `A` inside `M`. -/
def finSubsetsIn (M : Set ZFSet.{u}) [TransitiveModel M] (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => IsFiniteIn M s) (TransitiveModel.powersetIn M A)

/-- The members of `finSubsetsIn M A` are the finite subsets of `A` in `M`. -/
theorem mem_finSubsetsIn {A s : ZFSet.{u}} (hA : A ∈ M) :
    s ∈ finSubsetsIn M A ↔ s ∈ M ∧ s ⊆ A ∧ IsFiniteIn M s := by
  unfold finSubsetsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn hA]
  exact ⟨fun ⟨⟨h1, h2⟩, h3⟩ => ⟨h1, h2, h3⟩, fun ⟨h1, h2, h3⟩ => ⟨⟨h1, h2⟩, h3⟩⟩

theorem finSubsetsIn_mem {A : ZFSet.{u}} (hA : A ∈ M) : finSubsetsIn M A ∈ M :=
  TransitiveModel.sep_mem_of_definable definable1_isFiniteIn (TransitiveModel.powersetIn_mem hA)

omit [TransitiveModel M] in
/-- For a set `d` which is finite in `M` and any `α` and `β` there is a natural number `n` such that
neither `(α, n)` nor `(β, n)` lies in `d`. -/
theorem exists_nat_notMem_pair_dom {d : ZFSet.{u}} (hd : IsFiniteIn M d) (α β : ZFSet.{u}) :
    ∃ n : ℕ, ZFSet.pair α (zfNat n) ∉ d ∧ ZFSet.pair β (zfNat n) ∉ d := by
  have h (γ : ZFSet.{u}) : {n : ℕ | ZFSet.pair γ (zfNat n) ∈ d}.Finite :=
    hd.finite.preimage fun _ _ _ _ h ↦ zfNat_injective (ZFSet.pair_inj.mp h).2
  obtain ⟨n, hn⟩ := ((h α).union (h β)).exists_notMem
  exact ⟨n, not_or.mp hn⟩

end TopologyByExample.Forcing
