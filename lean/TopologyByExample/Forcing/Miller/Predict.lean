/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Finite
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.MartinAxiom.Hechler
public import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
public import TopologyByExample.Forcing.MartinAxiom.Towers
public import TopologyByExample.Forcing.MartinAxiom.Unions
public import TopologyByExample.Forcing.Miller.Real
public import TopologyByExample.Forcing.Sequence.Finite

/-!
# Predicting functions with the Miller real

There is one function `d` in the Miller extension which works for every real `x` of a larger model
that is approximated along the generic branch by finite families of the ground model, with
thresholds in the ground model. For such an `x` there is a sequence `a` of sets in the ground model
such that for each function `b` of the ground model there is an `n` with `b n < d n` for which `x`
and `a n` agree below `b n`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Coding countably many slots at every finite sequence

Fix a surjection from ω onto the pairs of a finite sequence and a natural
number. A slot of s decodes to s and an arbitrary second coordinate. At
every such slot we read the same entry, indexed by the length of s. -/

namespace MillerPredict

variable {E z n s l t j : ZFSet.{u}}

/-- A surjection enumerating every pair of a finite sequence and a natural. -/
abbrev Coding (E : ZFSet.{u}) : Prop :=
  IsSurjection ZFSet.omega (ZFSet.prod (finSeqs ZFSet.omega) ZFSet.omega) E

theorem exists_coding (M : Set ZFSet.{u}) [TransitiveModel M] : ∃ E ∈ M, Coding E := by
  have hw : ZFSet.omega ∈ M := omega_mem
  have hf := finSeqs_mem_of_mem hw
  exact hasSurjectionIn_of_hasInjectionIn (prod_mem hf hw) hw
    (ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega, ZFSet.omega_zero⟩)
    (isCountableIn_prod hf hw isCountableIn_finSeqs_omega isCountableIn_omega)

/-- The number n decodes to s and l. -/
def Code (E n s l : ZFSet.{u}) : Prop :=
  ZFSet.pair n (ZFSet.pair s l) ∈ E

/-- A slot of s is any index decoding to s in the first coordinate. -/
def Slot (E n s : ZFSet.{u}) : Prop :=
  ∃ l ∈ ZFSet.omega, Code E n s l

theorem definable_code (he : E ∈ M) : Definable3 M (Code E) := by
  refine (DefinablePred.bex_const trans (ran_mem he)
    ((Delta0Pred.isPair trans nonempty 2 3 0).toDefinable.and
      (Delta0Pred.pair_mem_const trans nonempty he 1 0).toDefinable)).of_iff fun ρ _ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, rfl, hp⟩ ↦ hp, fun h ↦ ⟨_, mem_ran.mpr ⟨_, h⟩, rfl, h⟩⟩

theorem definable_slot (he : E ∈ M) : Definable2 M (Slot E) :=
  DefinablePred.bex_const trans omega_mem
    ((definable_code he).reindex (fun | 0 => 1 | 1 => 2 | _ => 0))

theorem decode (hE : Coding E) (hn : n ∈ ZFSet.omega) :
    ∃ s ∈ finSeqs ZFSet.omega, ∃ l ∈ ZFSet.omega, Code E n s l := by
  obtain ⟨p, hp, -⟩ := hE.1.2 n hn
  obtain ⟨s, hs, l, hl, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hE.1.1 hp)).2
  exact ⟨s, hs, l, hl, hp⟩

theorem Code.unique (h : Code E n s l) (hE : Coding E) (h' : Code E n t j) :
    s = t ∧ l = j :=
  ZFSet.pair_inj.mp ((isFunction_of_isFunc hE.1).2 n _ _ h h')

/-- Repeat an arbitrary real at each slot according to the length of
the decoded sequence. This also works in an extension with the same coding. -/
theorem read_lengths (he : E ∈ M) (hE : Coding E) (hz : z ∈ omegaFunsIn M) :
    ∃ d ∈ omegaFunsIn M, ∀ n ∈ ZFSet.omega, ∀ s, Slot E n s → apply d n = apply z (dom s) := by
  obtain ⟨hzm, hz'⟩ := mem_omegaFunsIn.mp hz
  have hw : ZFSet.omega ∈ M := omega_mem
  let Q (n i) := ∃ s ∈ finSeqs ZFSet.omega, Slot E n s ∧
    ∃ k ∈ ZFSet.omega, k = dom s ∧ ZFSet.pair k i ∈ z
  have hq : Definable2 M Q := DefinablePred.bex_const trans (finSeqs_mem_of_mem hw)
    (((definable_slot he).reindex (fun | 0 => 1 | _ => 0)).and
      (DefinablePred.bex_const trans hw ((Delta0Pred.isDom trans nonempty 1 0).toDefinable.and
        (Delta0Pred.pair_mem_const trans nonempty hzm 0 3).toDefinable)))
  have ht : ∀ n ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, Q n i := by
    intro n hn
    obtain ⟨s, hs, hslot⟩ := decode hE hn
    have hk := finSeqs_dom_mem_omega hs
    obtain ⟨i, hi, -⟩ := hz'.2 _ hk
    exact ⟨i, (ZFSet.pair_mem_prod.mp (hz'.1 hi)).2, s, hs, hslot, _, hk, rfl, hi⟩
  obtain ⟨d, hd, hD, hsel⟩ := exists_selector_of_definable hw hw hq ht
  refine ⟨d, mem_omegaFunsIn.mpr ⟨hd, hD⟩, fun n hn s hslot ↦ ?_⟩
  obtain ⟨l, -, hc⟩ := hslot
  obtain ⟨t, -, ⟨j, -, hc'⟩, _, -, rfl, hi⟩ := hsel n hn
  rw [(hc.unique hE hc').1, apply_eq_of_mem (isFunction_of_isFunc hz') hi]

end MillerPredict

/-! ### Enumerating finite families on the slots of a node

For each finite sequence choose an enumeration of its nonempty finite family.
Interlace these enumerations according to the coding of pairs. -/

namespace MillerPredict

variable {B E : ZFSet.{u}}

/-- Each node has an internal enumeration of its row, chosen uniformly. -/
theorem enumerate_rows (hb : B ∈ M) (hB : ZFSet.IsFunc (finSeqs ZFSet.omega)
    (powersetIn M (powersetIn M ZFSet.omega)) B)
    (hfin : ∀ s ∈ finSeqs ZFSet.omega, apply B s ≠ ∅ ∧ IsFiniteIn M (apply B s)) :
    ∃ F ∈ M, ZFSet.IsFunc (finSeqs ZFSet.omega)
      (funsIn M ZFSet.omega (powersetIn M ZFSet.omega)) F ∧
      ∀ s ∈ finSeqs ZFSet.omega, IsSurjection ZFSet.omega (apply B s) (apply F s) := by
  have hw : ZFSet.omega ∈ M := omega_mem
  have hx := powersetIn_mem hw
  let S (s g) := ∃ Y ∈ powersetIn M (powersetIn M ZFSet.omega),
    ZFSet.pair s Y ∈ B ∧ IsSurjection ZFSet.omega Y g
  have hs : Definable2 M S := DefinablePred.bex_const trans (powersetIn_mem hx)
    ((Delta0Pred.pair_mem_const trans nonempty hb 1 0).toDefinable.and
      ((Delta0Pred.isSurjection trans nonempty 0 1 3).spec hw).toDefinable)
  have hex : ∀ s ∈ finSeqs ZFSet.omega,
      ∃ g ∈ funsIn M ZFSet.omega (powersetIn M ZFSet.omega), S s g := by
    intro s hsf
    have hy := apply_mem_codomain hB hsf
    obtain ⟨hym, hys⟩ := (mem_powersetIn hx).mp hy
    obtain ⟨hne, hsmall⟩ := hfin s hsf
    obtain ⟨y, hyy⟩ := (ZFSet.eq_empty_or_nonempty (apply B s)).resolve_left hne
    obtain ⟨g, hg, hsur⟩ := hasSurjectionIn_of_hasInjectionIn hym hw hyy
      (isCountableIn_of_isFiniteIn hym hsmall)
    refine ⟨g, (mem_funsIn hw hx).mpr ⟨hg, ?_, hsur.1.2⟩, _, hy,
      pair_apply_mem (isFunction_of_isFunc hB) ((dom_eq_of_isFunc hB).symm ▸ hsf), hsur⟩
    intro p hp
    obtain ⟨i, hi, x, hxx, rfl⟩ := ZFSet.mem_prod.mp (hsur.1.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hys hxx⟩
  obtain ⟨F, hf, hF, hsel⟩ := exists_selector_of_definable (finSeqs_mem_of_mem hw)
    (funsIn_mem hw hx) hs hex
  refine ⟨F, hf, hF, fun s hsf ↦ ?_⟩
  obtain ⟨Y, -, hp, hsur⟩ := hsel _ hsf
  rwa [apply_eq_of_mem (isFunction_of_isFunc hB) hp]

/-- One function a lists every member of each row on the slots of
that row. -/
theorem interlace (he : E ∈ M) (hE : Coding E) (hb : B ∈ M)
    (hB : ZFSet.IsFunc (finSeqs ZFSet.omega) (powersetIn M (powersetIn M ZFSet.omega)) B)
    (hfin : ∀ s ∈ finSeqs ZFSet.omega, apply B s ≠ ∅ ∧ IsFiniteIn M (apply B s)) :
    ∃ a ∈ funsIn M ZFSet.omega (powersetIn M ZFSet.omega),
      ∀ s ∈ finSeqs ZFSet.omega, ∀ y ∈ apply B s, ∃ n ∈ ZFSet.omega,
        Slot E n s ∧ ZFSet.pair n y ∈ a := by
  obtain ⟨F, hf, hF, hsur⟩ := enumerate_rows hb hB hfin
  have hw : ZFSet.omega ∈ M := omega_mem
  have hx := powersetIn_mem hw
  let Q (n y) := ∃ s ∈ finSeqs ZFSet.omega, ∃ l ∈ ZFSet.omega, Code E n s l ∧
    ∃ g ∈ ran F, ZFSet.pair s g ∈ F ∧ ZFSet.pair l y ∈ g
  have hq : Definable2 M Q := DefinablePred.bex_const trans (finSeqs_mem_of_mem hw)
    (DefinablePred.bex_const trans hw
      (((definable_code he).reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).and
        (DefinablePred.bex_const trans (ran_mem hf)
          ((Delta0Pred.pair_mem_const trans nonempty hf 2 0).toDefinable.and
            (Delta0Pred.pair_mem trans nonempty 1 4 0).toDefinable))))
  have hex : ∀ n ∈ ZFSet.omega, ∃ y ∈ powersetIn M ZFSet.omega, Q n y := by
    intro n hn
    obtain ⟨s, hs, l, hl, hc⟩ := decode hE hn
    obtain ⟨-, hg⟩ := (mem_funsIn hw hx).mp (apply_mem_codomain hF hs)
    obtain ⟨y, hy, -⟩ := hg.2 _ hl
    have hp := pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hs)
    exact ⟨y, (ZFSet.pair_mem_prod.mp (hg.1 hy)).2, s, hs, l, hl, hc,
      _, mem_ran.mpr ⟨s, hp⟩, hp, hy⟩
  obtain ⟨a, ha, hA, hsel⟩ := exists_selector_of_definable hw hx hq hex
  refine ⟨a, (mem_funsIn hw hx).mpr ⟨ha, hA⟩, fun s hs y hy ↦ ?_⟩
  obtain ⟨l, hl, hly⟩ := (hsur s hs).2 y hy
  obtain ⟨n, hn, hc⟩ := hE.2 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hl⟩)
  have hc' : Code E n s l := hc
  refine ⟨n, hn, ⟨l, hl, hc'⟩, ?_⟩
  obtain ⟨t, -, j, -, hc'', g, -, hp, hg⟩ := hsel n hn
  obtain ⟨rfl, rfl⟩ := hc'.unique hE hc''
  rw [← apply_eq_of_mem (isFunction_of_isFunc hF) hp] at hg
  have hval := (isFunction_of_isFunc (hsur _ hs).1).2 _ _ _ hly hg
  rw [hval]
  exact pair_apply_mem (isFunction_of_isFunc hA) ((dom_eq_of_isFunc hA).symm ▸ hn)

end MillerPredict

/-! ### A common precision for the slots of a finite family

A finite family at s has a representative slot for each of its members.
A single natural number bounds any given function on these representatives. -/

namespace MillerPredict

variable {E a b Y s : ZFSet.{u}}

/-- For every member of Y, one of its slots at s has b-value below k. -/
def Bound (E a b s Y k : ZFSet.{u}) : Prop :=
  ∀ y ∈ Y, ∃ n ∈ ZFSet.omega, Slot E n s ∧ ZFSet.pair n y ∈ a ∧
    ∃ l ∈ k, ZFSet.pair n l ∈ b

theorem definable_bound (he : E ∈ M) (ha : a ∈ M) (hb : b ∈ M) :
    Definable3 M (Bound E a b) :=
  DefinablePred.ball trans 1 (DefinablePred.bex_const trans omega_mem
    (((definable_slot he).reindex (fun | 0 => 0 | _ => 2)).and
      ((Delta0Pred.pair_mem_const trans nonempty ha 0 1).toDefinable.and
        (DefinablePred.bex trans 4
          (Delta0Pred.pair_mem_const trans nonempty hb 1 0).toDefinable))))

omit [TransitiveModel M] in
theorem exists_bound (hb : ZFSet.IsFunc ZFSet.omega ZFSet.omega b)
    (hY : IsFiniteIn M Y) (hrep : ∀ y ∈ Y, ∃ n ∈ ZFSet.omega, Slot E n s ∧ ZFSet.pair n y ∈ a) :
    ∃ k ∈ ZFSet.omega, Bound E a b s Y k := by
  have aux (Z : Set ZFSet.{u}) (hz : Z.Finite) :
      Z ⊆ {x | x ∈ Y} → ∃ k ∈ ZFSet.omega, ∀ y ∈ Z, ∃ n ∈ ZFSet.omega,
        Slot E n s ∧ ZFSet.pair n y ∈ a ∧ ∃ l ∈ k, ZFSet.pair n l ∈ b := by
    induction Z, hz using Set.Finite.induction_on with
    | empty => exact fun _ ↦ ⟨_, ZFSet.omega_zero, fun _ h ↦ h.elim⟩
    | @insert y Z _ _ ih =>
      intro hsub
      obtain ⟨k, hk, hprev⟩ := ih (fun _ hx ↦ hsub (Set.mem_insert_of_mem _ hx))
      obtain ⟨n, hn, hs, hny⟩ := hrep y (hsub (Set.mem_insert _ _))
      obtain ⟨l, hl, -⟩ := hb.2 _ hn
      have hlw := (ZFSet.pair_mem_prod.mp (hb.1 hl)).2
      refine ⟨_, union_mem_of_isOrdinal isOrdinal_omega hk (ZFSet.omega_succ hlw), fun x hx ↦ ?_⟩
      rcases Set.mem_insert_iff.mp hx with rfl | hx
      · exact ⟨n, hn, hs, hny, l, ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _)), hl⟩
      obtain ⟨i, hi, hs', hi', j, hj, hij⟩ := hprev x hx
      exact ⟨i, hi, hs', hi', j, ZFSet.mem_union.mpr (.inl hj), hij⟩
  exact aux _ (IsFiniteIn.finite hY) (Set.Subset.refl _)

variable {B m : ZFSet.{u}}

/-- A successful test at the split s and child i uses a precision k above
the b-values on representatives, with i above k and the threshold at k. -/
def Test (E a b B m s i : ZFSet.{u}) : Prop :=
  ∃ Y ∈ ran B, ZFSet.pair s Y ∈ B ∧ ∃ p ∈ ran m, ZFSet.pair s p ∈ m ∧
    ∃ k ∈ ZFSet.omega, k ∈ i ∧ Bound E a b s Y k ∧ ∃ l ∈ i, ZFSet.pair k l ∈ p

theorem definable_test (he : E ∈ M) (ha : a ∈ M) (hb : b ∈ M) (hB : B ∈ M) (hm : m ∈ M) :
    Definable2 M (Test E a b B m) :=
  DefinablePred.bex_const trans (ran_mem hB)
    ((Delta0Pred.pair_mem_const trans nonempty hB 1 0).toDefinable.and
      (DefinablePred.bex_const trans (ran_mem hm)
        ((Delta0Pred.pair_mem_const trans nonempty hm 2 0).toDefinable.and
          (DefinablePred.bex_const trans omega_mem ((DefinablePred.mem nonempty 0 4).and
            (((definable_bound he ha hb).reindex (fun | 0 => 3 | 1 => 2 | _ => 0)).and
              (DefinablePred.bex trans 4
                (Delta0Pred.pair_mem trans nonempty 1 0 2).toDefinable)))))))

/-- A finite row and its representatives give a threshold for success. -/
theorem test_above {X : ZFSet.{u}} (hB : ZFSet.IsFunc (finSeqs ZFSet.omega) X B)
    (hm : ZFSet.IsFunc (finSeqs ZFSet.omega) (omegaFunsIn M) m)
    (hb : ZFSet.IsFunc ZFSet.omega ZFSet.omega b)
    (hs : s ∈ finSeqs ZFSet.omega) (hfin : IsFiniteIn M (apply B s))
    (hrep : ∀ y ∈ apply B s, ∃ n ∈ ZFSet.omega, Slot E n s ∧ ZFSet.pair n y ∈ a) :
    ∃ N ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, N ∈ i → Test E a b B m s i := by
  obtain ⟨k, hk, hbound⟩ := exists_bound hb hfin hrep
  have hp := (mem_omegaFunsIn.mp (apply_mem_codomain hm hs)).2
  obtain ⟨l, hl, -⟩ := hp.2 _ hk
  have hlw := (ZFSet.pair_mem_prod.mp (hp.1 hl)).2
  have hy := pair_apply_mem (isFunction_of_isFunc hB) ((dom_eq_of_isFunc hB).symm ▸ hs)
  have hsp := pair_apply_mem (isFunction_of_isFunc hm) ((dom_eq_of_isFunc hm).symm ▸ hs)
  refine ⟨_, union_mem_of_isOrdinal isOrdinal_omega hk hlw, fun i hi hni ↦
    ⟨_, mem_ran.mpr ⟨_, hy⟩, hy, _, mem_ran.mpr ⟨_, hsp⟩, hsp, k, hk, ?_,
      hbound, l, ?_, hl⟩⟩
  · exact (isOrdinal_omega.mem hk).mem_of_subset_of_mem (isOrdinal_omega.mem hi)
      (fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)) hni
  exact (isOrdinal_omega.mem hlw).mem_of_subset_of_mem (isOrdinal_omega.mem hi)
    (fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)) hni

end MillerPredict

/-! ### Definable tests at a split along the Miller real

If a ground-model test accepts all sufficiently large immediate successors
at each split of a condition in the generic, some split of that condition
on the generic branch passes the test. -/

namespace MillerPredict

variable {H : Set ZFSet.{u}} {T : ZFSet.{u}}

/-- Meet a definable condition on the successor index at some split in T. -/
theorem hit_split (hH : IsGeneric (millerPoset M) H) (ht : T ∈ H)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hp : Definable2 M P)
    (hbig : ∀ s ∈ T, MillerSplit T s → ∃ N ∈ ZFSet.omega,
      ∀ i ∈ ZFSet.omega, N ∈ i → P s i) :
    ∃ s ∈ T, MillerSplit T s ∧ ∃ i ∈ ZFSet.omega,
      snoc s i ⊆ val H (millerRealName M) ∧ P s i := by
  let Q (R) := ∃ s ∈ T, MillerSplit T s ∧ ∃ i ∈ ZFSet.omega, P s i ∧
    ∃ v ∈ T, v = snoc s i ∧ ∃ t ∈ R, IsMillerStem R t ∧ v ⊆ t
  have htM := (mem_millerP.mp (hH.subset ht)).1
  have hd : Definable1 M Q := DefinablePred.bex_const trans htM
    (((DefinablePred.millerSplit 0 1).spec htM).and
      (DefinablePred.bex_const trans omega_mem
        ((hp.reindex (fun | 0 => 1 | _ => 0)).and (DefinablePred.bex_const trans htM
          ((PureDelta0.isSnoc 2 1 0).toDefinablePred.and
            (DefinablePred.bex trans 3 ((DefinablePred.millerStem 4 0).and
              (PureDelta0.subset 1 0).toDefinablePred)))))))
  have hdense : ∀ R ∈ (millerPoset M).P, (millerPoset M).Le R T →
      ∃ V ∈ (millerPoset M).P, (millerPoset M).Le V R ∧ Q V := by
    intro R _ hr
    obtain ⟨hR, -, hsub⟩ := millerPoset_le_iff.mp hr
    obtain ⟨s, hs⟩ := hR.exists_stem
    have hsp := hs.2.2.mono hsub
    obtain ⟨N, hn, hh⟩ := hbig _ (hsub hs.1) hsp
    obtain ⟨i, hi, hni, hv⟩ := hs.2.2 _ hn
    obtain ⟨t, ht', hvt, hts⟩ := hR.exists_split hv
    have hstem := hts.stem_subtree ht'
    exact ⟨_, mem_millerP.mpr (hR.subtree ht'), millerSubtree_le hR ht',
      s, hsub hs.1, hsp, i, hi, hh _ hi hni, _, hsub hv, rfl, t, hstem.1, hstem, hvt⟩
  obtain ⟨V, hv, ⟨s, hs, hsp, i, hi, hpi, _, -, rfl, t, -, hstem, hvt⟩, -⟩ :=
    hH.meets_definable_denseBelow ht hd hdense
  exact ⟨s, hs, hsp, i, hi, fun _ hx ↦ hstem.subset_real hH hv (hvt hx), hpi⟩

end MillerPredict

/-! ### Predicting a finite family approximation with one Miller real

A single function in the Miller extension works for every external real
admitting a ground-model family of approximations with ground-model
thresholds along the generic branch. -/

namespace MillerPredict

variable {H : Set ZFSet.{u}} {E d T x B m : ZFSet.{u}}

/-- Interlace the finite rows. Given any ground-model b, the generic real
crosses the threshold at some split at a precision exceeding the b-value
on one representative of each member of that row. -/
theorem predict (hH : IsGeneric (millerPoset M) H) (he : E ∈ M) (hE : Coding E)
    (hd : ∀ n ∈ ZFSet.omega, ∀ s, Slot E n s →
      apply d n = apply (val H (millerRealName M)) (dom s))
    (ht : T ∈ H) (hb : B ∈ M)
    (hB : ZFSet.IsFunc (finSeqs ZFSet.omega) (powersetIn M (powersetIn M ZFSet.omega)) B)
    (hfin : ∀ s ∈ finSeqs ZFSet.omega, apply B s ≠ ∅ ∧ IsFiniteIn M (apply B s))
    (hm : m ∈ M) (hF : ZFSet.IsFunc (finSeqs ZFSet.omega) (omegaFunsIn M) m)
    (happ : ∀ s ∈ T, MillerSplit T s → ∀ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega,
      snoc s i ⊆ val H (millerRealName M) → apply (apply m s) k ∈ i →
        ∃ y ∈ apply B s, ∀ j ∈ k, (j ∈ x ↔ j ∈ y)) :
    ∃ a ∈ funsIn M ZFSet.omega (powersetIn M ZFSet.omega),
      ∀ b ∈ omegaFunsIn M, ∃ n ∈ ZFSet.omega, apply b n ∈ apply d n ∧
        ∀ j ∈ apply b n, (j ∈ x ↔ j ∈ apply a n) := by
  obtain ⟨a, ha, hrep⟩ := interlace he hE hb hB hfin
  obtain ⟨ham, hA⟩ := (mem_funsIn omega_mem (powersetIn_mem omega_mem)).mp ha
  refine ⟨a, ha, fun b hbm ↦ ?_⟩
  obtain ⟨hbm, hf⟩ := mem_omegaFunsIn.mp hbm
  have hT := mem_millerP.mp (hH.subset ht)
  obtain ⟨s, hs, hsp, i, hi, hreal, Y, -, hy, p, -, hp, k, hk, hki, hbound, l, hli, hl⟩ :=
    hit_split hH ht (definable_test he ham hbm hb hm) (fun s hs _ ↦
      test_above hB hF hf (hT.2.1 hs) (hfin _ (hT.2.1 hs)).2 (hrep _ (hT.2.1 hs)))
  have hmki : apply (apply m s) k ∈ i := by
    have hfun := (mem_omegaFunsIn.mp (apply_mem_codomain hF (hT.2.1 hs))).2
    rw [← apply_eq_of_mem (isFunction_of_isFunc hF) hp] at hl
    rwa [apply_eq_of_mem (isFunction_of_isFunc hfun) hl]
  obtain ⟨y, hys, hx⟩ := happ _ hs hsp _ hk _ hi hreal hmki
  rw [apply_eq_of_mem (isFunction_of_isFunc hB) hy] at hys
  obtain ⟨n, hn, hslot, hny, r, hr, hnr⟩ := hbound _ hys
  refine ⟨n, hn, ?_, ?_⟩
  · rw [apply_eq_of_mem (isFunction_of_isFunc hf) hnr, hd n hn s hslot,
      apply_eq_of_mem (isFunction_of_isFunc (isFunc_millerReal hH))
        (hreal (mem_snoc.mpr (.inl rfl)))]
    exact (isOrdinal_omega.mem hi).isTransitive _ hki hr
  rw [apply_eq_of_mem (isFunction_of_isFunc hf) hnr, apply_eq_of_mem (isFunction_of_isFunc hA) hny]
  exact fun j hj ↦ hx _ ((isOrdinal_omega.mem hk).isTransitive _ hr hj)

/-- There is one predictor d in the Miller extension, chosen independently of
the target x, the condition T and the families of approximations and thresholds. -/
theorem exists_predictor (N : CTM.{u}) (hH : IsGeneric (millerPoset N.carrier) H) :
    ∃ d ∈ omegaFunsIn (N.extend _ hH).carrier, ∀ x : ZFSet.{u}, ∀ T ∈ H, ∀ B ∈ N.carrier,
      ZFSet.IsFunc (finSeqs ZFSet.omega)
        (powersetIn N.carrier (powersetIn N.carrier ZFSet.omega)) B →
      (∀ s ∈ finSeqs ZFSet.omega, apply B s ≠ ∅ ∧ IsFiniteIn N.carrier (apply B s)) →
      ∀ m ∈ N.carrier, ZFSet.IsFunc (finSeqs ZFSet.omega) (omegaFunsIn N.carrier) m →
      (∀ s ∈ T, MillerSplit T s → ∀ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega,
        snoc s i ⊆ val H (millerRealName N.carrier) → apply (apply m s) k ∈ i →
          ∃ y ∈ apply B s, ∀ j ∈ k, (j ∈ x ↔ j ∈ y)) →
      ∃ a ∈ funsIn N.carrier ZFSet.omega (powersetIn N.carrier ZFSet.omega),
        ∀ b ∈ omegaFunsIn N.carrier, ∃ n ∈ ZFSet.omega, apply b n ∈ apply d n ∧
          ∀ j ∈ apply b n, (j ∈ x ↔ j ∈ apply a n) := by
  obtain ⟨E, he, hE⟩ := exists_coding N.carrier
  have he' : E ∈ (N.extend _ hH).carrier := subset_genericExtension _ hH.one_mem he
  obtain ⟨d, hd, hh⟩ := read_lengths he' hE (millerReal_mem_omegaFunsIn N hH)
  exact ⟨d, hd, fun _ _ ht _ hb hB hfin _ hm hF ↦ predict hH he hE hh ht hb hB hfin hm hF⟩

end MillerPredict

end TopologyByExample.Forcing
