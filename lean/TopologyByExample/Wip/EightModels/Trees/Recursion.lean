/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Trees.Coded
import TopologyByExample.Wip.EightModels.Trees.BorelCount
import TopologyByExample.Wip.EightModels.Trees.Poset
import TopologyByExample.Forcing.Examples.OCADefs
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer028

/-!
# The increasing sequence of systems

Assume the continuum hypothesis in a transitive model `N`, and let `U` be a set of reals with the
section property and with localization for the tests of the model. By a recursion of length `ω₁` we
extend a given directed system of requests to an increasing sequence of directed systems such that
every family of sets with parameters is decided by one of them, and every bounded array has a list
which belongs to one of them.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.EightModels.Trees

open Forcing TransitiveModel Forcing.EightModels PartitionTight RandomGuess Encodable

variable {N : Set ZFSet.{u}} [TransitiveModel N] {U T : ZFSet.{u}} {b Q : ℕ → ℕ → ℕ}

/-- The localization property in the form used in the recursion. The set `T` consists of pairs of
a number `i` and a list, and the vectors of values are coded by numbers in base `b i j`. -/
@[expose] def Loc (N : Set ZFSet.{u}) [TransitiveModel N] (U T : ZFSet.{u}) (b Q : ℕ → ℕ → ℕ) :
    Prop :=
  ∀ (i : ℕ) (G : List (Pt U) → ℕ → ℕ), (Bor (Tests N U) fun l (p : ℕ × ℕ) ↦ G l p.1 = p.2) →
    (∀ l j, G l j < b i j ^ (Q i j * Q i j)) → ∃ S : ℕ → ℕ → Prop,
      (Bor (Tests N U) fun _ (p : ℕ × ℕ) ↦ S p.1 p.2) ∧ (∀ l, ∃ k, ∀ j ≥ k, S j (G l j)) ∧
        ∃ S', ZFSet.pair (zfNat i) S' ∈ T ∧ ∀ j c i', S j c → i' < Q i j * Q i j →
          ZFSet.pair (zfNat j) (zfNat (digit (b i j) c i')) ∈ S'

/-- One task: a family is decided for parameters of bounded length, and there is a list if the
family is a bounded array with decided values. -/
private theorem exists_task (hU : IsSpace N U) (hs : SectionProperty N U) (hb : Primrec₂ b)
    (hQ : ∀ i, Primrec (Q i)) (hQm : ∀ i, Monotone (Q i)) (hQu : ∀ i n, ∃ j, n < Q i j)
    (hloc : Loc N U T b Q) {R A : List (Pt U) → ℕ × ℕ → Prop} (hR : Bor (Tests N U) R)
    (hD : Dir R) (hA : Bor (Tests N U) A) (i : ℕ) :
    ∃ R', Bor (Tests N U) R' ∧ Dir R' ∧ Ext R' R ∧
      (∀ l : List (Pt U), l.length ≤ i → ∀ n, Frc R' A l n ∨ Frc R' (fun l p ↦ ¬ A l p) l n) ∧
      (Arr A (b i) → Dec R A → ∃ S, ZFSet.pair (zfNat i) S ∈ T ∧
        Lst R' A fun j e ↦ ZFSet.pair (zfNat j) (zfNat e) ∈ S) := by
  have h𝓑 := testClass hU hs
  obtain ⟨d, hd, -⟩ := h𝓑.sect h𝓑.zero
  obtain ⟨R₁, hR₁, hD₁, he₁, h₁⟩ := exists_dec h𝓑 hR hD (A := fun l p ↦ l.length ≤ i ∧ A l p)
    (by tests h𝓑 hd [hA]) (m := i) fun _ _ h ↦ h.1
  have h₁' (l : List (Pt U)) (hl : l.length ≤ i) (n : ℕ) :
      Frc R₁ A l n ∨ Frc R₁ (fun l p ↦ ¬ A l p) l n := by
    simpa only [Frc, hl, true_and] using h₁ l n
  by_cases h : Arr A (b i) ∧ Dec R A
  swap
  · exact ⟨R₁, hR₁, hD₁, he₁, h₁', fun h₂ h₃ ↦ (h ⟨h₂, h₃⟩).elim⟩
  obtain ⟨S, ⟨-, S', hS', hSS'⟩, R₂, hR₂, hD₂, he₂, h₂⟩ := exists_dir_list h𝓑 hR₁ hD₁ hA
    (h.2.ext he₁) h.1.1 h.1.2 (hb.comp (.const i) .id) (hQ i) (hQm i) (hQu i)
    (Λ := fun S ↦ (Bor (Tests N U) fun _ (p : ℕ × ℕ) ↦ S p.1 p.2) ∧
      ∃ S', ZFSet.pair (zfNat i) S' ∈ T ∧ ∀ j c i', S j c → i' < Q i j * Q i j →
          ZFSet.pair (zfNat j) (zfNat (digit (b i j) c i')) ∈ S') (fun _ h ↦ h.1)
    fun G hG hGb ↦
      let ⟨S, h₁, h₂, h₃⟩ := hloc i G hG hGb
      ⟨S, ⟨h₁, h₃⟩, h₂⟩
  refine ⟨R₂, hR₂, hD₂, he₂.trans he₁, fun l hl n ↦ (h₁' l hl n).imp (·.ext he₂) (·.ext he₂),
    fun _ _ ↦ ⟨S', hS', fun l ↦ ?_⟩⟩
  obtain ⟨l', n', h'⟩ := h₂ l
  refine ⟨l', n', fun k hk j e he ↦ (h' k hk j e he).imp (·.ext he₂) ?_⟩
  rintro ⟨c, hc, i', hi', rfl⟩
  exact hSS' j c i' hc hi'

/-- A countable chain of coded systems has a common extension. -/
private theorem exists_below (hU : IsSpace N U) (hs : SectionProperty N U) {α r B₀ : ZFSet.{u}}
    (hα : α ∈ aleph1In N) (hr : r ∈ N) (hrf : ZFSet.IsFunc α (borelIn N (tspace U)) r)
    (hB₀ : B₀ ∈ borelIn N (tspace U)) (hD₀ : Dir (rel U B₀))
    (hD : ∀ β ∈ α, Dir (rel U (apply r β)) ∧ Ext (rel U (apply r β)) (rel U B₀))
    (hc : ∀ β ∈ α, ∀ γ ∈ β, Ext (rel U (apply r β)) (rel U (apply r γ))) :
    ∃ R, Bor (Tests N U) R ∧ Dir R ∧ Ext R (rel U B₀) ∧
      ∀ β ∈ α, Ext R (rel U (apply r β)) := by
  have h𝓑 := testClass hU hs
  have hY := hU.tspace.mem
  have hBN := borelIn_mem (N := N) hY
  have hαN := trans aleph1In_mem hα
  have hω := omega_mem (M := N)
  obtain ⟨d, hd, -⟩ := h𝓑.sect h𝓑.zero
  rcases (isCountableIn_iff_empty_or_surj hαN).mp (isCountableIn_of_mem_aleph1In hα) with
    rfl | ⟨s, hsN, hsf, hss⟩
  · exact ⟨_, bor_rel hB₀, hD₀, .refl _, fun β h ↦ (ZFSet.notMem_empty β h).elim⟩
  have hsα (k : ℕ) : apply s (zfNat k) ∈ α := apply_mem_codomain hsf (zfNat_mem_omega k)
  have hrB {β : ZFSet.{u}} (hβ : β ∈ α) : apply r β ∈ borelIn N (tspace U) :=
    apply_mem_codomain hrf hβ
  have hso := isOrdinal_aleph1In.mem hα
  let V (k : ℕ) : List (Pt U) → ℕ × ℕ → Prop := rel U (apply r (apply s (zfNat k)))
  have hV (k) : Bor (Tests N U) (V k) := bor_rel (hrB (hsα k))
  have hu : Primrec fun n : ℕ ↦ (n.unpair.1.unpair.2, n.unpair.2) :=
    .pair (Primrec.snd.comp (Primrec.unpair.comp (Primrec.fst.comp .unpair)))
      (Primrec.snd.comp .unpair)
  have hu' : Primrec fun n : ℕ ↦ n.unpair.1.unpair.1 :=
    Primrec.fst.comp (Primrec.unpair.comp (Primrec.fst.comp .unpair))
  obtain ⟨J, hJ, hJ'⟩ := exists_change hU
    (f := fun p ↦ Nat.pair p.1.unpair.1.unpair.2 p.1.unpair.2)
    ((Primrec₂.natPair.comp .fst .snd).comp (hu.comp .fst))
  obtain ⟨K, hK, hK'⟩ := exists_change hU
    (f := fun p ↦ if p.1.unpair.1.unpair.1 = p.2 then p.1 else p.1 + 1)
    (Primrec.ite (Primrec.eq.comp (hu'.comp .fst) .snd) .fst (Primrec.succ.comp .fst))
  have hjoin : Bor (Tests N U) fun l (p : (ℕ × ℕ) × ℕ) ↦ V p.1.1 l (p.1.2, p.2) := by
    have h₁ := Tests.iUnion hU (T := fun k l n ↦ n.unpair.1.unpair.1 = k ∧
      V k l (n.unpair.1.unpair.2, n.unpair.2)) (fun k ↦ by
        have : Bor (Tests N U) fun l (n : ℕ) ↦ n.unpair.1.unpair.1 = k ∧
            V k l (n.unpair.1.unpair.2, n.unpair.2) :=
          .and h𝓑 (.eq h𝓑 hd (Nm.data hu') (Nm.data (.const k)))
            (.comp h𝓑 hd (hV k) Tm.self (Nm.data hu))
        simpa [Bor] using this)
      (P := fun k z ↦ K z z k ∧ ∃ β ∈ α, ∃ B ∈ borelIn N (tspace U), ZFSet.pair k β ∈ s ∧
        ZFSet.pair β B ∈ r ∧ ∃ w ∈ B, J z w k) (by zfdef [hJ, hK]) fun k l n ↦ by
          refine and_congr ?_ ⟨?_, fun h ↦ ⟨_, hsα k, _, hrB (hsα k), pair_apply_mem
            (isFunction_of_isFunc hsf) ((dom_eq_of_isFunc hsf).symm ▸ zfNat_mem_omega k),
            pair_apply_mem (isFunction_of_isFunc hrf) ((dom_eq_of_isFunc hrf).symm ▸ hsα k),
            _, h, (hJ' _ _ _ _ _).mpr ⟨rfl, rfl⟩⟩⟩
          · rw [hK']
            simp only [true_and]
            split_ifs with h <;> simp [h]
          · rintro ⟨β, -, B, hB, hkβ, hβB, w, hw, hJw⟩
            obtain ⟨-, l', n', rfl⟩ := ZFSet.mem_sep.mp ((mem_of_mem_borelIn hY hB).2 hw)
            obtain ⟨rfl, rfl⟩ := (hJ' _ _ _ _ _).mp hJw
            change _ ∈ apply r (apply s (zfNat k))
            rwa [apply_eq_of_mem (isFunction_of_isFunc hsf) hkβ,
              apply_eq_of_mem (isFunction_of_isFunc hrf) hβB]
    refine (congrArg (· ∈ Tests N U) (funext fun l ↦ funext fun n ↦ propext ?_)).mp h₁
    simp
  obtain ⟨R, hR, hRD, hRe⟩ := exists_join h𝓑 hjoin (fun k ↦ (hD _ (hsα k)).1) fun i j ↦ by
    rcases (hso.mem (hsα i)).mem_trichotomous (hso.mem (hsα j)) with h | h | h
    · exact .inl (hc _ (hsα j) _ h)
    · exact .inl (by simp only [V, h]; exact .refl _)
    · exact .inr (hc _ (hsα i) _ h)
  refine ⟨R, hR, hRD, (hRe 0).trans (hD _ (hsα 0)).2, fun β hβ ↦ ?_⟩
  obtain ⟨k, hk, hkβ⟩ := hss β hβ
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  have := hRe k
  rwa [show V k = rel U (apply r β) by
    simp only [V, apply_eq_of_mem (isFunction_of_isFunc hsf) hkβ]] at this

/-- The condition on the system `v` at the stage `α`, where `r` is the sequence of the earlier
systems and `e` is an enumeration of the tasks. -/
private def Step (DIR : ZFSet.{u} → Prop) (EXT ARR : ZFSet.{u} → ZFSet.{u} → Prop)
    (DEC LST : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (𝔅 O T W e B₀ α r v : ZFSet.{u}) : Prop :=
  DIR v ∧ EXT v B₀ ∧ (∀ β ∈ α, ∀ S ∈ 𝔅, ZFSet.pair β S ∈ r → EXT v S) ∧
    ∀ A ∈ 𝔅, ∀ i ∈ ZFSet.omega.{u}, ∀ β ∈ O, ZFSet.pair (ZFSet.pair (ZFSet.pair A i) β) α ∈ e →
      DEC v A i ∧ (ARR A i → (∃ γ ∈ α, ∃ S ∈ 𝔅, ZFSet.pair γ S ∈ r ∧
        ∀ m ∈ ZFSet.omega.{u}, DEC S A m) → ∃ S ∈ W, ZFSet.pair i S ∈ T ∧ LST v A S)

/-- Countably many countable ordinals have a common bound. -/
theorem exists_countable_bound {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 N P)
    (h : ∀ n : ℕ, ∃ α ∈ aleph1In N, P (zfNat n) α) :
    ∃ β ∈ aleph1In N, ∀ n : ℕ, ∃ α ∈ β, P (zfNat n) α := by
  have hω := omega_mem (M := N)
  obtain ⟨s, hs, hsf, hsm⟩ := exists_selector_of_definable hω aleph1In_mem hP
    (forall_omega.mpr h)
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hs)
    (fun y hy ↦ by
      obtain ⟨_, hz⟩ := mem_ran.mp hy
      exact (ZFSet.pair_mem_prod.mp (hsf.1 hz)).2) (hasInjectionIn_ran_of_func hω hs hsf)
  refine ⟨β, hβ, fun n ↦ ⟨_, hb _ (mem_ran.mpr ⟨zfNat n, pair_apply_mem (isFunction_of_isFunc hsf)
    ((dom_eq_of_isFunc hsf).symm ▸ zfNat_mem_omega n)⟩), hsm _ (zfNat_mem_omega n)⟩⟩

/-- Every task is met again after each stage. -/
private theorem exists_late {D e t γ : ZFSet.{u}} (he : e ∈ N)
    (hei : IsInjection (ZFSet.prod D (aleph1In N)) (aleph1In N) e) (ht : t ∈ D)
    (htN : t ∈ N) (hγ : γ ∈ aleph1In N) :
    ∃ β ∈ aleph1In N, ∃ α ∈ aleph1In N, ZFSet.pair (ZFSet.pair t β) α ∈ e ∧ γ ∈ α := by
  by_contra! hcon
  have h1 := aleph1In_mem (M := N)
  have ho := isOrdinal_aleph1In (M := N)
  have hsγ : insert γ γ ∈ aleph1In N := isLimitOrdinal_aleph1In.2.2 _ hγ
  have hsγN := trans h1 hsγ
  have hv {β : ZFSet.{u}} (hβ : β ∈ aleph1In N) :
      ∃ α ∈ insert γ γ, ZFSet.pair (ZFSet.pair t β) α ∈ e := by
    obtain ⟨α, hα, -⟩ := hei.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨ht, hβ⟩)
    have hα1 := (ZFSet.pair_mem_prod.mp (hei.1.1 hα)).2
    refine ⟨α, ZFSet.mem_insert_iff.mpr ?_, hα⟩
    rcases (ho.mem hα1).mem_trichotomous (ho.mem hγ) with h | h | h
    · exact .inr h
    · exact .inl h
    · exact (hcon β hβ α hα1 hα h).elim
  refine not_isCountableIn_aleph1In (M := N) (hasInjectionIn_trans h1 hsγN omega_mem
    ⟨ZFSet.pairSep (fun β α ↦ ZFSet.pair (ZFSet.pair t β) α ∈ e) (aleph1In N) (insert γ γ),
      pairSep_mem (by zfdef) h1 hsγN, ⟨pairSep_subset, fun β hβ ↦ ?_⟩,
      fun β hβ β' hβ' α _ h h' ↦ ?_⟩
    (isCountableIn_of_mem_aleph1In hsγ))
  · obtain ⟨α, hα, h⟩ := hv hβ
    exact ⟨α, pair_mem_pairSep.mpr ⟨hβ, hα, h⟩, fun α' h' ↦
      (isFunction_of_isFunc hei.1).2 _ _ _ (pair_mem_pairSep.mp h').2.2 h⟩
  · have h := (pair_mem_pairSep.mp h).2.2
    have h' := (pair_mem_pairSep.mp h').2.2
    exact (ZFSet.pair_inj.mp (hei.2 _ (ZFSet.pair_mem_prod.mpr ⟨ht, hβ⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨ht, hβ'⟩) _ (ZFSet.pair_mem_prod.mp (hei.1.1 h)).2 h h')).2

/-- **The sequence of systems.** -/
theorem exists_systems (hCH : CHIn N) (hU : IsSpace N U) (hs : SectionProperty N U)
    {R₀ : List (Pt U) → ℕ × ℕ → Prop} (hR₀ : Bor (Tests N U) R₀) (hD₀ : Dir R₀)
    (hb : Primrec₂ b) (hQ : ∀ i, Primrec (Q i)) (hQm : ∀ i, Monotone (Q i))
    (hQu : ∀ i n, ∃ j, n < Q i j) (hT : T ∈ N) (hloc : Loc N U T b Q) :
    ∃ g ∈ N, ZFSet.IsFunc (aleph1In N) (borelIn N (tspace U)) g ∧
      (∀ α ∈ aleph1In N, Dir (rel U (apply g α)) ∧ Ext (rel U (apply g α)) R₀) ∧
      (∀ α ∈ aleph1In N, ∀ β ∈ α, Ext (rel U (apply g α)) (rel U (apply g β))) ∧
      (∀ A ∈ borelIn N (tspace U), ∃ α ∈ aleph1In N, Dec (rel U (apply g α)) (rel U A)) ∧
      ∀ A ∈ borelIn N (tspace U), ∀ i, Arr (rel U A) (b i) → ∃ α ∈ aleph1In N, ∃ S,
        ZFSet.pair (zfNat i) S ∈ T ∧ Lst (rel U (apply g α)) (rel U A) fun j e ↦
          ZFSet.pair (zfNat j) (zfNat e) ∈ S := by
  have hY := hU.tspace.mem
  have hBN := borelIn_mem (N := N) hY
  have hω := omega_mem (M := N)
  have h1 := aleph1In_mem (M := N)
  have ho := isOrdinal_aleph1In (M := N)
  have hWN := ran_mem hT
  have hBω := prod_mem hBN hω
  obtain ⟨B₀, hB₀, rfl⟩ := exists_rel hR₀
  have hB₀N := trans hBN hB₀
  obtain ⟨DIR, hDIR, hDIR'⟩ := exists_coded_dir hU
  obtain ⟨EXT, hEXT, hEXT'⟩ := exists_coded_ext hU
  obtain ⟨DEC, hDEC, hDEC'⟩ := exists_coded_dec hU
  obtain ⟨ARR, hARR, hARR'⟩ := exists_coded_arr hU hb
  obtain ⟨LST, hLST, hLST'⟩ := exists_coded_lst hU
  obtain ⟨e, he, hei⟩ : HasInjectionIn N (ZFSet.prod (ZFSet.prod (borelIn N (tspace U))
      ZFSet.omega) (aleph1In N)) (aleph1In N) :=
    hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In omega_subset_aleph1In hBω h1
      (hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In omega_subset_aleph1In hBN hω
        (hasInjectionIn_borelIn hCH hY) (hasInjectionIn_of_subset hω omega_subset_aleph1In))
      (hasInjectionIn_of_subset h1 fun _ h ↦ h)
  have hsub {B : ZFSet.{u}} (hB : B ∈ borelIn N (tspace U)) : B ⊆ tspace U :=
    (mem_of_mem_borelIn hY hB).2
  have hdec {B A : ZFSet.{u}} (hB : B ∈ borelIn N (tspace U)) (hA : A ∈ borelIn N (tspace U)) :
      (∀ m ∈ ZFSet.omega.{u}, DEC B A m) ↔ Dec (rel U B) (rel U A) := by
    simp only [forall_omega, hDEC' B (hsub hB) A (hsub hA)]
    exact ⟨fun h l n ↦ h l.length l le_rfl n, fun h _ l _ n ↦ h l n⟩
  obtain ⟨g, hg, hstep⟩ := exists_ord_seq_of_step h1 ho hBN hB₀
    (Step := Step DIR EXT ARR DEC LST (borelIn N (tspace U)) (aleph1In N) T (ran T) e B₀)
    (by unfold Step; zfdef [hDIR, hEXT, hDEC, hARR, hLST]) fun α hα r hr hrf ih ↦ by
      have hrB {β : ZFSet.{u}} (hβ : β ∈ α) : apply r β ∈ borelIn N (tspace U) :=
        apply_mem_codomain hrf hβ
      have hrp {β : ZFSet.{u}} (hβ : β ∈ α) : ZFSet.pair β (apply r β) ∈ r :=
        pair_apply_mem (isFunction_of_isFunc hrf) ((dom_eq_of_isFunc hrf).symm ▸ hβ)
      have hαo := ho.mem hα
      obtain ⟨R, hR, hRD, hR0, hRe⟩ := exists_below hU hs hα hr hrf hB₀ hD₀ (fun β hβ ↦
        ⟨(hDIR' _ (hsub (hrB hβ))).mp (ih β hβ).1,
          (hEXT' _ (hsub (hrB hβ)) _ (hsub hB₀)).mp (ih β hβ).2.1⟩) fun β hβ γ hγ ↦ by
        have hγα := hαo.isTransitive _ hβ hγ
        exact (hEXT' _ (hsub (hrB hβ)) _ (hsub (hrB hγα))).mp ((ih β hβ).2.2.1 γ hγ _ (hrB hγα)
          (pair_mem_restrict.mpr ⟨hrp hγα, hγ⟩))
      -- the system for the task of the stage
      suffices h : ∃ R', Bor (Tests N U) R' ∧ Dir R' ∧ Ext R' R ∧
          ∀ A ∈ borelIn N (tspace U), ∀ i : ℕ, ∀ β ∈ aleph1In N,
            ZFSet.pair (ZFSet.pair (ZFSet.pair A (zfNat i)) β) α ∈ e →
            (∀ l : List (Pt U), l.length ≤ i → ∀ n, Frc R' (rel U A) l n ∨
              Frc R' (fun l p ↦ ¬ rel U A l p) l n) ∧
            (Arr (rel U A) (b i) → Dec R (rel U A) → ∃ S, ZFSet.pair (zfNat i) S ∈ T ∧
              Lst R' (rel U A) fun j e ↦ ZFSet.pair (zfNat j) (zfNat e) ∈ S) by
        obtain ⟨R', hR', hD', he', h⟩ := h
        obtain ⟨v, hv, rfl⟩ := exists_rel hR'
        refine ⟨v, hv, (hDIR' _ (hsub hv)).mpr hD', (hEXT' _ (hsub hv) _ (hsub hB₀)).mpr
          (he'.trans hR0), fun β hβ S hS hβS ↦ (hEXT' _ (hsub hv) _ (hsub hS)).mpr ?_,
          fun A hA ↦ forall_omega.mpr fun i β hβ hβe ↦ ⟨(hDEC' _ (hsub hv) _ (hsub hA) i).mpr
            (h A hA i β hβ hβe).1, fun h₁ h₂ ↦ ?_⟩⟩
        · rw [← apply_eq_of_mem (isFunction_of_isFunc hrf) hβS]
          exact he'.trans (hRe β hβ)
        · obtain ⟨γ, hγ, S, hS, hγS, hSA⟩ := h₂
          rw [← apply_eq_of_mem (isFunction_of_isFunc hrf) hγS] at hSA
          obtain ⟨S', hS', hL⟩ := (h A hA i β hβ hβe).2 ((hARR' _ (hsub hA) i).mp h₁)
            (((hdec (hrB hγ) hA).mp hSA).ext (hRe γ hγ))
          exact ⟨S', mem_ran.mpr ⟨_, hS'⟩, hS', (hLST' _ (hsub hv) _ (hsub hA) S').mpr hL⟩
      by_cases h : ∃ A ∈ borelIn N (tspace U), ∃ i : ℕ, ∃ β ∈ aleph1In N,
          ZFSet.pair (ZFSet.pair (ZFSet.pair A (zfNat i)) β) α ∈ e
      · obtain ⟨A, hA, i, β, hβ, hβe⟩ := h
        obtain ⟨R', hR', hD', he', h⟩ :=
          exists_task hU hs hb hQ hQm hQu hloc hR hRD (bor_rel hA) i
        refine ⟨R', hR', hD', he', fun A' hA' i' β' hβ' hβe' ↦ ?_⟩
        obtain ⟨h₁, -⟩ := ZFSet.pair_inj.mp (hei.2 _ (ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hA, zfNat_mem_omega i⟩, hβ⟩) _ (ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hA', zfNat_mem_omega i'⟩, hβ'⟩) _ hα hβe hβe')
        obtain ⟨rfl, h₂⟩ := ZFSet.pair_inj.mp h₁
        obtain rfl := PartitionForcing.zfNat_injective h₂
        exact h
      · exact ⟨R, hR, hRD, .refl _, fun A hA i β hβ hβe ↦ (h ⟨A, hA, i, β, hβ, hβe⟩).elim⟩
  obtain ⟨hgN, hgf⟩ := (mem_funsIn h1 hBN).mp hg
  have hgB {α : ZFSet.{u}} (hα : α ∈ aleph1In N) : apply g α ∈ borelIn N (tspace U) :=
    apply_mem_codomain hgf hα
  have hgp {α : ZFSet.{u}} (hα : α ∈ aleph1In N) : ZFSet.pair α (apply g α) ∈ g :=
    pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hα)
  have hext {α : ZFSet.{u}} (hα : α ∈ aleph1In N) {β : ZFSet.{u}} (hβ : β ∈ α) :
      Ext (rel U (apply g α)) (rel U (apply g β)) := by
    have hβ1 := ho.isTransitive _ hα hβ
    exact (hEXT' _ (hsub (hgB hα)) _ (hsub (hgB hβ1))).mp ((hstep α hα).2.2.1 β hβ _ (hgB hβ1)
      (pair_mem_restrict.mpr ⟨hgp hβ1, hβ⟩))
  have h0a : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  have hdec' (A) (hA : A ∈ borelIn N (tspace U)) :
      ∃ α ∈ aleph1In N, Dec (rel U (apply g α)) (rel U A) := by
    have hAN := trans hBN hA
    obtain ⟨β, hβ, h⟩ := exists_countable_bound (N := N)
      (P := fun m α ↦ ∃ v ∈ borelIn N (tspace U), ZFSet.pair α v ∈ g ∧ DEC v A m)
      (by zfdef [hDEC]) fun m ↦ by
        have ht : ZFSet.pair A (zfNat m) ∈ ZFSet.prod (borelIn N (tspace U)) ZFSet.omega :=
          ZFSet.pair_mem_prod.mpr ⟨hA, zfNat_mem_omega m⟩
        obtain ⟨β, hβ, α, hα, hβα, -⟩ := exists_late he hei ht (trans hBω ht) h0a
        exact ⟨α, hα, _, hgB hα, hgp hα,
          ((hstep α hα).2.2.2 A hA _ (zfNat_mem_omega m) β hβ hβα).1⟩
    refine ⟨β, hβ, fun l n ↦ ?_⟩
    obtain ⟨α, hα, v, hv, hαv, h⟩ := h l.length
    rw [← apply_eq_of_mem (isFunction_of_isFunc hgf) hαv] at hv h
    exact ((hDEC' _ (hsub hv) _ (hsub hA) _).mp h l le_rfl n).imp (·.ext (hext hβ hα))
      (·.ext (hext hβ hα))
  refine ⟨g, hgN, hgf, fun α hα ↦ ⟨(hDIR' _ (hsub (hgB hα))).mp (hstep α hα).1,
    (hEXT' _ (hsub (hgB hα)) _ (hsub hB₀)).mp (hstep α hα).2.1⟩, fun α hα β ↦ hext hα, hdec',
    fun A hA i hAi ↦ ?_⟩
  obtain ⟨γ, hγ, hγA⟩ := hdec' A hA
  have ht : ZFSet.pair A (zfNat i) ∈ ZFSet.prod (borelIn N (tspace U)) ZFSet.omega :=
    ZFSet.pair_mem_prod.mpr ⟨hA, zfNat_mem_omega i⟩
  obtain ⟨β, hβ, α, hα, hβα, hγα⟩ := exists_late he hei ht (trans hBω ht) hγ
  obtain ⟨S, -, hS, hL⟩ := ((hstep α hα).2.2.2 A hA _ (zfNat_mem_omega i) β hβ hβα).2
    ((hARR' _ (hsub hA) i).mpr hAi) ⟨γ, hγα, _, hgB hγ, pair_mem_restrict.mpr ⟨hgp hγ, hγα⟩,
      (hdec (hgB hγ) hA).mpr hγA⟩
  exact ⟨α, hα, S, hS, (hLST' _ (hsub (hgB hα)) _ (hsub hA) S).mp hL⟩

end TopologyByExample.EightModels.Trees
