/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Card
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.MartinAxiom.Hechler
public import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
public import TopologyByExample.Forcing.MartinAxiom.Towers
public import TopologyByExample.Forcing.MartinAxiom.Unions
public import TopologyByExample.Forcing.Miller.Cone
public import TopologyByExample.Forcing.Miller.Fusion
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.DependentChoice

/-!
# Approximating the values of a slalom above every node of a Miller tree

Let a table record which conditions of Miller forcing decide that the `n`-th value of a name is
a given finite set of sets of naturals. If the number of members of the `n`-th value is bounded
in advance for each `n`, then every condition has an extension with the following property. For
each finite sequence `s` there are a finite set `B` of sets of naturals and a function `m` such
that, whenever `s ⌢ i` is a node and `m k < i`, the condition above `s ⌢ i` decides the value with
index `dom s`, and each of its members agrees below `k` with a member of `B`.

The step at a single node is the theorem `MillerApprox.one_cone` of Codex (OpenAI's AI model).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerSlalom

open TransitiveModel MillerApprox

variable {N : Set ZFSet.{u}} [TransitiveModel N] {W : ℕ → ℕ}
  {Δ Y S T U B m s n i k j c p q r A A' : ZFSet.{u}}

/-- A table of decisions about the finite values of a name for a sequence of finite sets of sets
of naturals: the entry `(p, (n, A))` says that `p` decides that the `n`-th value is `A`. -/
structure Table (N : Set ZFSet.{u}) [TransitiveModel N] (W : ℕ → ℕ) (Y Δ : ZFSet.{u}) : Prop where
  mem : Δ ∈ N
  values : Y ∈ N
  sub : ∀ p n A, ZFSet.pair p (ZFSet.pair n A) ∈ Δ → p ∈ millerP N ∧ A ∈ Y
  mono : ∀ p q r, (millerPoset N).Le q p → ZFSet.pair p r ∈ Δ → ZFSet.pair q r ∈ Δ
  real : ∀ A ∈ Y, A ⊆ powersetIn N ZFSet.omega
  bound : ∀ p (n : ℕ) A, ZFSet.pair p (ZFSet.pair (zfNat n) A) ∈ Δ → {x | x ∈ A}.encard ≤ W n

/-- Every index is decided densely below the condition `T`. -/
def Decides (N : Set ZFSet.{u}) [TransitiveModel N] (Δ T : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ p, (millerPoset N).Le p T →
    ∃ q, (millerPoset N).Le q p ∧ ∃ A, ZFSet.pair q (ZFSet.pair n A) ∈ Δ

/-- The finite set `B` and the function `m` control the value with index `dom s` above the
children of `s` in `S`. -/
def Controls (N : Set ZFSet.{u}) [TransitiveModel N] (Y Δ s S B m : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∀ v ∈ S, v = snoc s i →
    (∃ l ∈ i, ZFSet.pair k l ∈ m) → k ⊆ i ∧ ∃ c ∈ millerP N, ∃ A ∈ Y,
      ZFSet.pair c (ZFSet.pair (dom s) A) ∈ Δ ∧ (∀ w ∈ S, w ⊆ v ∨ v ⊆ w → w ∈ c) ∧
        ∀ w ∈ A, ∃ y ∈ B, ∀ j ∈ k, (j ∈ w ↔ j ∈ y)

/-- Some finite set and some function control the value with index `dom s`. -/
def Good (N : Set ZFSet.{u}) [TransitiveModel N] (Y Δ s S : ZFSet.{u}) : Prop :=
  ∃ B ∈ powersetIn N (powersetIn N ZFSet.omega), (¬ B = ∅ ∧ IsFiniteIn N B) ∧
    ∃ m ∈ omegaFunsIn N, Controls N Y Δ s S B m

private theorem definable_snoc : Definable3 N fun v s i ↦ v = snoc s i :=
  (PureDelta0.isSnoc 1 2 0).toDefinablePred

theorem Table.definable_good (h : Table N W Y Δ) : Definable2 N (Good N Y Δ) := by
  have h₁ := h.mem
  have h₂ := h.values
  have h₃ : powersetIn N (powersetIn N ZFSet.omega) ∈ N :=
    powersetIn_mem (powersetIn_mem omega_mem)
  have h₄ : omegaFunsIn N ∈ N := omegaFunsIn_mem
  have h₅ : millerP N ∈ N := millerP_mem
  have hd : Definable2 N fun s S ↦ ∃ B ∈ powersetIn N (powersetIn N ZFSet.omega),
      (¬ B = ∅ ∧ IsFiniteIn N B) ∧ ∃ m ∈ omegaFunsIn N,
        ∀ i ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∀ v ∈ S, v = snoc s i →
    (∃ l ∈ i, ZFSet.pair k l ∈ m) → k ⊆ i ∧ ∃ c ∈ millerP N, ∃ A ∈ Y,
      ZFSet.pair c (ZFSet.pair (dom s) A) ∈ Δ ∧ (∀ w ∈ S, w ⊆ v ∨ v ⊆ w → w ∈ c) ∧
        ∀ w ∈ A, ∃ y ∈ B, ∀ j ∈ k, (j ∈ w ↔ j ∈ y) := by
    zfdef [definable1_isFiniteIn (M := N), definable_snoc (N := N)]
  exact hd

omit [TransitiveModel N] in
private theorem exists_list {A : Set ZFSet.{u}} {n : ℕ} (h : A.encard ≤ n) :
    ∃ f : Fin n → ZFSet.{u}, ∀ x ∈ A, ∃ j, f j = x := by
  have hf : A.Finite := Set.finite_of_encard_le_coe h
  have hc : hf.toFinset.card ≤ n := by
    rw [hf.encard_eq_coe_toFinset_card] at h
    exact_mod_cast h
  refine ⟨fun j ↦ hf.toFinset.toList.getD j ∅, fun x hx ↦ ?_⟩
  obtain ⟨j, hj, he⟩ := List.mem_iff_getElem.mp
    (Finset.mem_toList.mpr (hf.mem_toFinset.mpr hx))
  refine ⟨⟨j, (Finset.length_toList _ ▸ hj).trans_le hc⟩, ?_⟩
  simp [List.getElem?_eq_getElem hj, he]

theorem Good.anti (h : Good N Y Δ s T) (hs : S ⊆ T) : Good N Y Δ s S := by
  obtain ⟨B, hB, hB', m, hm, hh⟩ := h
  refine ⟨B, hB, hB', m, hm, fun i hi k hk v hv he hl ↦ ?_⟩
  obtain ⟨hki, c, hc, A, hA, hd, hsub, hx⟩ := hh i hi k hk v (hs hv) he hl
  exact ⟨hki, c, hc, A, hA, hd, fun w hw ↦ hsub w (hs hw), hx⟩

/-- One node can be controlled without destroying the splits kept at the level `n`. -/
theorem Table.refine_node (h : Table N W Y Δ) (hT : IsMillerTree N T) (hd : Decides N Δ T)
    (hn : n ∈ ZFSet.omega) (hs : s ∈ finSeqs ZFSet.omega) :
    ∃ S, MillerLeAt N n S T ∧ Good N Y Δ s S := by
  have h₁ := h.mem
  have h₂ := h.values
  have hsm : s ∈ N := trans (finSeqs_mem_of_mem omega_mem) hs
  have hds := finSeqs_dom_mem_omega hs
  have hdm := dom_mem hsm
  let I := ZFSet.sep (fun c ↦ ∃ A ∈ Y, ZFSet.pair c (ZFSet.pair (dom s) A) ∈ Δ) (millerP N)
  have hI : I ∈ N := by
    have hd : Definable1 N fun c ↦ ∃ A ∈ Y, ZFSet.pair c (ZFSet.pair (dom s) A) ∈ Δ := by zfdef
    exact sep_mem_of_definable hd millerP_mem
  have hsel : Definable2 N fun c A ↦ ZFSet.pair c (ZFSet.pair (dom s) A) ∈ Δ := by zfdef
  obtain ⟨F, hF, hFf, hFd⟩ := exists_selector_of_definable hI h₂ hsel
    fun c hc ↦ (ZFSet.mem_sep.mp hc).2
  have hid : Definable2 N fun c y : ZFSet.{u} ↦ y = c := by zfdef
  obtain ⟨E, hE, hEf, hEd⟩ := exists_selector_of_definable hI (millerP_mem (M := N)) hid
    fun c hc ↦ ⟨c, (ZFSet.mem_sep.mp hc).1, rfl⟩
  let P (k z c : ZFSet.{u}) := ∃ A ∈ Y, ZFSet.pair c A ∈ F ∧ ∃ w ∈ A, ∀ j ∈ k, (j ∈ w ↔ j ∈ z)
  have hP : Definable3 N P := by
    have : Definable3 N fun k z c ↦
      ∃ A ∈ Y, ZFSet.pair c A ∈ F ∧ ∃ w ∈ A, ∀ j ∈ k, (j ∈ w ↔ j ∈ z) := by zfdef
    exact this
  have hFa {c A} (hc : ZFSet.pair c A ∈ F) : A = apply F c :=
    (apply_eq_of_mem (isFunction_of_isFunc hFf) hc).symm
  have hcut {w i : ZFSet.{u}} (hw : w ∈ N) (hi : i ∈ ZFSet.omega) :
      ∃ y ∈ powersetIn N i, ∀ j ∈ i, (j ∈ w ↔ j ∈ y) := by
    have him : i ∈ N := trans omega_mem hi
    have hd : Definable1 N fun j ↦ j ∈ w := by zfdef
    exact ⟨_, (mem_powersetIn him).mpr ⟨sep_mem_of_definable hd him, ZFSet.sep_subset⟩,
      fun j hj ↦ ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨hj, h⟩, fun h ↦ (ZFSet.mem_sep.mp h).2⟩⟩
  have hYm {A w} (hA : A ∈ Y) (hw : w ∈ A) : w ∈ N := trans (trans h₂ hA) hw
  obtain ⟨d, hdn⟩ := mem_omega_iff.mp hds
  have hw : ∀ i ∈ ZFSet.omega, snoc s i ∈ T → ∃ c ∈ I,
      (millerPoset N).Le (apply E c) (millerSubtree T (snoc s i)) ∧
        ∃ f : Fin (W d) → ZFSet.{u}, ∀ y ∈ powersetIn N i, P i y c → ∃ j, f j = y := by
    intro i hi hiT
    obtain ⟨c, hc, A, hA⟩ := hd _ hds _ (millerSubtree_le hT hiT)
    obtain ⟨hcP, hAY⟩ := h.sub _ _ _ hA
    have hcI : c ∈ I := ZFSet.mem_sep.mpr ⟨hcP, A, hAY, hA⟩
    refine ⟨c, hcI, (hEd c hcI).symm ▸ hc, ?_⟩
    have hb := h.bound c d (apply F c) (hdn ▸ hFd c hcI)
    obtain ⟨f, hf⟩ := exists_list hb
    refine ⟨fun j ↦ ZFSet.sep (fun x ↦ x ∈ f j) i, fun y hy ⟨A', _, hcA, w, hwA, hwy⟩ ↦ ?_⟩
    obtain ⟨j, hj⟩ := hf w (hFa hcA ▸ hwA)
    have hyi := ((mem_powersetIn (trans omega_mem hi)).mp hy).2
    refine ⟨j, ZFSet.ext fun x ↦ ?_⟩
    rw [ZFSet.mem_sep, hj]
    exact ⟨fun ⟨hx, hxw⟩ ↦ (hwy x hx).mp hxw, fun hx ↦ ⟨hyi hx, (hwy x (hyi hx)).mpr hx⟩⟩
  have hcoh : ∀ c ∈ I, ∀ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, k ⊆ i →
      ∀ z ∈ powersetIn N k, P k z c → ∃ y ∈ powersetIn N i, P i y c ∧ Match k z y := by
    intro c _ k _ i hi hki z _ ⟨A, hA, hcA, w, hwA, hwz⟩
    obtain ⟨y, hy, hyw⟩ := hcut (hYm hA hwA) hi
    exact ⟨y, hy, ⟨A, hA, hcA, w, hwA, hyw⟩, fun j hj ↦ (hyw j (hki hj)).symm.trans (hwz j hj)⟩
  obtain ⟨S, hS, B, hB, hBs, hBn, hBf, m, hm, C, -, hCI, -, L, hLw, hL, hh⟩ :=
    one_cone hT hn hs hI hE hEf hP hcoh hw
  refine ⟨S, hS, B, (mem_powersetIn (powersetIn_mem omega_mem)).mpr ⟨hB, hBs⟩, ⟨hBn, hBf⟩, m, hm,
    fun i hi k hk v hv he ⟨l, hl, hkl⟩ ↦ ?_⟩
  subst he
  have hmk : apply m k ∈ i := by
    rwa [apply_eq_of_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp hm).2) hkl]
  have hLi : L ∈ i := (isOrdinal_omega.mem hLw).mem_of_subset_of_mem (isOrdinal_omega.mem hi)
    (hL k hk).1 hmk
  obtain ⟨c, hc, hsub, hx⟩ := hh i hi hLi hv
  have hcI := hCI hc
  rw [hEd c hcI] at hsub
  have hA := apply_mem_codomain hFf hcI
  refine ⟨fun _ hj ↦ (isOrdinal_omega.mem hi).isTransitive _ hmk ((hL k hk).2 hj),
    c, (ZFSet.mem_sep.mp hcI).1, _, hA, hFd c hcI,
    fun w hw hwv ↦ hsub (ZFSet.mem_sep.mpr ⟨hw, hwv⟩),
    fun w hw ↦ ?_⟩
  obtain ⟨z, hz, hzw⟩ := hcut (hYm hA hw) hk
  obtain ⟨y, hy, hyz⟩ := hx k hk hmk z hz ⟨_, hA, pair_apply_mem (isFunction_of_isFunc hFf)
    ((dom_eq_of_isFunc hFf).symm ▸ hcI), w, hw, hzw⟩
  exact ⟨y, hy, fun j hj ↦ (hzw j hj).trans (hyz j hj).symm⟩

theorem Decides.mono (h : Decides N Δ T) (hs : (millerPoset N).Le S T) : Decides N Δ S :=
  fun n hn p hp ↦ h n hn p (hp.trans hs)

/-- By fusion all nodes can be controlled by a single condition. -/
theorem Table.exists_good (h : Table N W Y Δ) (hT : IsMillerTree N T) (hd : Decides N Δ T) :
    ∃ S, (millerPoset N).Le S T ∧ ∀ s ∈ finSeqs ZFSet.omega, Good N Y Δ s S := by
  have hFS : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  obtain h0 | ⟨g, hg, hfunc, hsur⟩ :=
    (isCountableIn_iff_empty_or_surj hFS).mp isCountableIn_finSeqs_omega
  · exact (ZFSet.notMem_empty _ (h0 ▸ empty_mem_finSeqs_omega)).elim
  have hTP := mem_millerP.mpr hT
  let B := ZFSet.sep (fun U ↦ (millerPoset N).Le U T) (millerP N)
  have hTN := hT.1
  have hb : B ∈ N := by
    have hd : Definable1 N fun U ↦ (millerPoset N).Le U T := by
      zfdef [definable_le (millerPoset N)]
    exact sep_mem_of_definable hd millerP_mem
  have htB : T ∈ B := ZFSet.mem_sep.mpr ⟨hTP, .refl hTP⟩
  let R (j U V : ZFSet.{u}) := (j ∈ ZFSet.omega ∧ MillerLeAt N j V U) ∧
    ∃ s ∈ finSeqs ZFSet.omega, ZFSet.pair j s ∈ g ∧ Good N Y Δ s V
  have hR : Definable3 N R :=
    ((DefinablePred.mem_const omega_mem 0).and (DefinablePred.millerLeAt 0 2 1)).and
      (DefinablePred.bex_const trans hFS
        ((Delta0Pred.pair_mem_const trans nonempty hg 1 0).toDefinable.and
          (h.definable_good.reindex (fun | 0 => 0 | _ => 3))))
  obtain ⟨f, hf, hF, hstart, hstep⟩ := exists_sequence_of_definable hb htB hR
    (fun j hj U hu ↦ by
      obtain ⟨hu', hu''⟩ := ZFSet.mem_sep.mp hu
      have he := apply_mem_codomain hfunc hj
      obtain ⟨V, hV, hVg⟩ := h.refine_node (mem_millerP.mp hu') (hd.mono hu'') hj he
      exact ⟨V, ZFSet.mem_sep.mpr ⟨hV.le.mem_left, hV.le.trans hu''⟩, ⟨hj, hV⟩, _, he,
        pair_apply_mem (isFunction_of_isFunc hfunc) ((dom_eq_of_isFunc hfunc).symm ▸ hj), hVg⟩)
  have hF' : ZFSet.IsFunc ZFSet.omega (millerP N) f := by
    refine ⟨fun p hp ↦ ?_, hF.2⟩
    obtain ⟨j, hj, U, hu, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hj, (ZFSet.mem_sep.mp hu).1⟩
  obtain ⟨S, -, hs⟩ := miller_fusion hf hF' (fun j hj ↦ (hstep j hj).1.2)
  refine ⟨S, hstart ▸ (hs ∅ ZFSet.omega_zero).le, fun s hsm ↦ ?_⟩
  obtain ⟨j, hj, hjs⟩ := hsur s hsm
  obtain ⟨s', -, hjs', hh⟩ := (hstep j hj).2
  have heq : s = s' := (apply_eq_of_mem (isFunction_of_isFunc hfunc) hjs).symm.trans
    (apply_eq_of_mem (isFunction_of_isFunc hfunc) hjs')
  subst heq
  exact hh.anti (hs _ (ZFSet.omega_succ hj)).subset

/-- Choose the two outputs in succession, constraining the second selection
to use the already chosen first value. -/
private theorem select_two {X Y Z : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hx : X ∈ N) (hy : Y ∈ N) (hz : Z ∈ N) (hp : Definable3 N P)
    (he : ∀ x ∈ X, ∃ y ∈ Y, ∃ z ∈ Z, P x y z) :
    ∃ f ∈ N, ZFSet.IsFunc X Y f ∧ ∃ g ∈ N, ZFSet.IsFunc X Z g ∧
      ∀ x ∈ X, P x (apply f x) (apply g x) := by
  have h : Definable2 N (fun x y ↦ ∃ z ∈ Z, P x y z) :=
    DefinablePred.bex_const trans hz (hp.reindex (fun | 0 => 1 | 1 => 2 | _ => 0))
  obtain ⟨f, hf, hF, hall⟩ := exists_selector_of_definable hx hy h he
  let Q (x z) := ∃ y ∈ Y, ZFSet.pair x y ∈ f ∧ P x y z
  have hQ : Definable2 N Q := DefinablePred.bex_const trans hy
    ((Delta0Pred.pair_mem_const trans nonempty hf 1 0).toDefinable.and
      (hp.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)))
  have hex : ∀ x ∈ X, ∃ z ∈ Z, Q x z := by
    intro x h
    obtain ⟨z, hz, he⟩ := hall x h
    exact ⟨z, hz, _, apply_mem_codomain hF h, pair_apply_mem (isFunction_of_isFunc hF)
      ((dom_eq_of_isFunc hF).symm ▸ h), he⟩
  obtain ⟨g, hg, hG, hh⟩ := exists_selector_of_definable hx hz hQ hex
  refine ⟨f, hf, hF, g, hg, hG, fun x h ↦ ?_⟩
  obtain ⟨y, -, hxy, he⟩ := hh x h
  rwa [apply_eq_of_mem (isFunction_of_isFunc hF) hxy]

/-- The finite sets and the functions controlling all nodes can be chosen in the model. -/
theorem Table.select (h : Table N W Y Δ) (hS : S ∈ N)
    (hg : ∀ s ∈ finSeqs ZFSet.omega, Good N Y Δ s S) :
    ∃ B ∈ N, ZFSet.IsFunc (finSeqs ZFSet.omega) (powersetIn N (powersetIn N ZFSet.omega)) B ∧
      ∃ m ∈ N, ZFSet.IsFunc (finSeqs ZFSet.omega) (omegaFunsIn N) m ∧
        ∀ s ∈ finSeqs ZFSet.omega, (¬ apply B s = ∅ ∧ IsFiniteIn N (apply B s)) ∧
          Controls N Y Δ s S (apply B s) (apply m s) := by
  have h₁ := h.mem
  have h₂ := h.values
  have h₅ : millerP N ∈ N := millerP_mem
  let P (s B m : ZFSet.{u}) := (¬ B = ∅ ∧ IsFiniteIn N B) ∧ Controls N Y Δ s S B m
  have hP : Definable3 N P := by
    have : Definable3 N fun s B m ↦ (¬ B = ∅ ∧ IsFiniteIn N B) ∧
        ∀ i ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∀ v ∈ S, v = snoc s i →
    (∃ l ∈ i, ZFSet.pair k l ∈ m) → k ⊆ i ∧ ∃ c ∈ millerP N, ∃ A ∈ Y,
      ZFSet.pair c (ZFSet.pair (dom s) A) ∈ Δ ∧ (∀ w ∈ S, w ⊆ v ∨ v ⊆ w → w ∈ c) ∧
        ∀ w ∈ A, ∃ y ∈ B, ∀ j ∈ k, (j ∈ w ↔ j ∈ y) := by
      zfdef [definable1_isFiniteIn (M := N), definable_snoc (N := N)]
    exact this
  exact select_two (finSeqs_mem_of_mem omega_mem)
    (powersetIn_mem (powersetIn_mem omega_mem)) omegaFunsIn_mem hP fun s hs ↦
      let ⟨B, hB, hB', m, hm, hh⟩ := hg s hs
      ⟨B, hB, m, hm, hB', hh⟩

end TopologyByExample.Forcing.MillerSlalom
