/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.HechlerQSet.Poset
public import TopologyByExample.Forcing.IndependentSplitting.Extension
public import TopologyByExample.Forcing.IndependentSplitting.Limits
public import TopologyByExample.Forcing.IndependentSplitting.ModelTrace
public import TopologyByExample.Forcing.Model.Sections
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# The covering property after Laver-Prikry forcing

Let `J` be an ideal of sets of natural numbers in a transitive model. The conditions of the
Laver-Prikry poset of `J` are the pairs of a finite sequence and an assignment of members of `J` to
the finite sequences; values in the assigned sets are to be avoided. The poset keeps the covering
property for `h` if for each sequence of nonempty traces, indexed by a set outside `J`, some
countable ordinal belongs to the traces with indices in a set outside `J`.

For a stationary set `S` of the extension, let `S_t` be the set of countable ordinals which some
condition with first coordinate `t` forces into `S`. If a finite set works for `S_t`, then it works
for the sets given by the immediate successors of `t`, with the exception of successors by
elements of a member of `J`. All these exceptions are avoided by one condition.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Hechler Forcing.Avoid CccPrecaliber

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
  {J F O Y e h φ ψ s t w : ZFSet.{u}} {H : Set ZFSet.{u}}

/-- The set `F` consists of the assignments of members of the ideal `J` to the finite
sequences. -/
structure IsAssignments (N : Set ZFSet.{u}) [TransitiveModel N] (J F : ZFSet.{u}) : Prop where
  mem : F ∈ N
  ideal_mem : J ∈ N
  mem_iff : ∀ φ, φ ∈ F ↔ φ ∈ N ∧ φ ⊆ ZFSet.prod natSeqs ZFSet.omega ∧
    ∀ w ∈ natSeqs.{u}, natSection φ w ∈ J
  down : ∀ X ∈ J, ∀ Z ∈ N, Z ⊆ X → Z ∈ J
  union : ∀ X ∈ J, ∀ Z ∈ J, X ∪ Z ∈ J
  empty : ∅ ∈ J

/-- The order of the pairs of a finite sequence and an assignment. -/
noncomputable def laverLe (F : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun p q ↦ ∃ s ∈ natSeqs, ∃ φ ∈ F, ∃ t ∈ natSeqs, ∃ ψ ∈ F, p = ZFSet.pair s φ ∧
    q = ZFSet.pair t ψ ∧ ALe s φ t ψ) (ZFSet.prod natSeqs F) (ZFSet.prod natSeqs F)

/-- For each sequence of nonempty traces indexed by a positive set, some countable ordinal belongs
to the traces with indices in a positive set. -/
def HasPositiveLimits (N : Set ZFSet.{u}) [TransitiveModel N] (e h J : ZFSet.{u}) : Prop :=
  ∀ X ∈ N, X ⊆ ZFSet.omega → X ∉ J → ∀ V ∈ N, IsTraceSeq N e h X V →
    ∃ β ∈ aleph1In N, ZFSet.sep (fun j ↦ ZFSet.pair j β ∈ V) X ∉ J

theorem pair_mem_laverLe (hs : s ∈ natSeqs.{u}) (hφ : φ ∈ F) (ht : t ∈ natSeqs.{u}) (hψ : ψ ∈ F) :
    ZFSet.pair (ZFSet.pair s φ) (ZFSet.pair t ψ) ∈ laverLe F ↔ ALe s φ t ψ := by
  refine pair_mem_pairSep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hφ⟩,
    ZFSet.pair_mem_prod.mpr ⟨ht, hψ⟩, s, hs, φ, hφ, t, ht, ψ, hψ, rfl, rfl, h⟩⟩
  rintro ⟨-, -, _, -, _, -, _, -, _, -, h1, h2, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
  exact h

theorem laverLe_mem (hF : F ∈ N) : laverLe F ∈ N := by
  have hP := prod_mem (natSeqs_mem (V := N)) hF
  have hraw := PureDelta0.bex.{u} 2 (PureDelta0.bex 4 (PureDelta0.bex 4 (PureDelta0.bex 6
    ((PureDelta0.isPair 3 2 4).and ((PureDelta0.isPair 1 0 5).and
      (delta0_ale 8 6 1 3 2 0))))))
  refine pairSep_mem ((hraw.toDefinable2 (M := N) [natSeqs, F, ZFSet.omega]
    (by simp [natSeqs_mem, hF, omega_mem])).of_iff fun ρ _ ↦ ?_) hP hP
  refine exists_congr fun s ↦ and_congr_right fun _ ↦ exists_congr fun φ ↦ and_congr_right
    fun _ ↦ exists_congr fun t ↦ and_congr_right fun _ ↦ exists_congr fun ψ ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ale_iff

/-- Induction on finite sequences. -/
theorem fs_induction {Q : ZFSet.{u} → Prop} (h0 : Q ∅)
    (hs : ∀ r ∈ natSeqs, ∀ k ∈ ZFSet.omega.{u}, Q r → Q (snoc r k)) (ht : t ∈ natSeqs) : Q t := by
  generalize hd : dom t = d
  induction d using ZFSet.inductionOn generalizing t with
  | h d ih =>
    rcases eq_empty_or_snoc ht with rfl | ⟨r, hr, k, hk, rfl⟩
    · exact h0
    · exact hs r hr k hk (ih (dom r) (hd ▸ dom_snoc hr hk ▸ ZFSet.mem_insert _ _) hr rfl)

theorem finite_initial (ht : t ∈ natSeqs.{u}) : {s | s ∈ natSeqs.{u} ∧ s ⊆ t}.Finite := by
  refine fs_induction (Q := fun t ↦ {s | s ∈ natSeqs.{u} ∧ s ⊆ t}.Finite) ?_
    (fun r hr k hk ih ↦ ?_) ht
  · exact (Set.finite_singleton ∅).subset fun s hs ↦
      (ZFSet.eq_empty s).mpr fun x hx ↦ ZFSet.notMem_empty x (hs.2 hx)
  · refine (ih.insert (snoc r k)).subset fun s ⟨hs, h⟩ ↦ ?_
    exact ((subset_snoc_iff hs hr hk).mp h).imp id fun h ↦ ⟨hs, h⟩

namespace IsAssignments

/-- The assignments include the empty one. -/
theorem empty_mem (hF : IsAssignments N J F) : ∅ ∈ F := by
  refine (hF.mem_iff _).mpr ⟨TransitiveModel.empty_mem N, ZFSet.empty_subset _, fun w _ ↦ ?_⟩
  have : natSection ∅ w = ∅ := (ZFSet.eq_empty _).mpr fun k hk ↦
    ZFSet.notMem_empty _ (mem_natSection.mp hk).2
  exact this.symm ▸ hF.empty

theorem union_mem (hF : IsAssignments N J F) (hφ : φ ∈ F) (hψ : ψ ∈ F) : φ ∪ ψ ∈ F := by
  obtain ⟨h1, h2, h3⟩ := (hF.mem_iff φ).mp hφ
  obtain ⟨h4, h5, h6⟩ := (hF.mem_iff ψ).mp hψ
  refine (hF.mem_iff _).mpr ⟨TransitiveModel.union_mem h1 h4,
    fun z hz ↦ (ZFSet.mem_union.mp hz).elim (h2 ·) (h5 ·), fun w hw ↦ ?_⟩
  have : natSection (φ ∪ ψ) w = natSection φ w ∪ natSection ψ w := by
    ext k
    simp only [mem_natSection, ZFSet.mem_union]
    tauto
  exact this ▸ hF.union _ (h3 w hw) _ (h6 w hw)

/-- Finitely many assignments have an upper bound. -/
theorem exists_finite_union (hF : IsAssignments N J F) {A : Set ZFSet.{u}} (hA : A.Finite)
    {f : ZFSet.{u} → ZFSet.{u}} (hf : ∀ x ∈ A, f x ∈ F) (hφ : φ ∈ F) :
    ∃ ψ ∈ F, φ ⊆ ψ ∧ ∀ x ∈ A, f x ⊆ ψ := by
  induction A, hA using Set.Finite.induction_on with
  | empty => exact ⟨φ, hφ, fun _ h ↦ h, fun x hx ↦ hx.elim⟩
  | @insert a A _ _ ih =>
    obtain ⟨ψ, hψ, h1, h2⟩ := ih fun x hx ↦ hf x (.inr hx)
    refine ⟨ψ ∪ f a, hF.union_mem hψ (hf a (.inl rfl)), fun z hz ↦ ZFSet.mem_union.mpr
      (.inl (h1 hz)), fun x hx z hz ↦ ZFSet.mem_union.mpr ?_⟩
    rcases hx with rfl | hx
    exacts [.inr hz, .inl (h2 x hx hz)]

/-- A set in the model which is covered by finitely many small sets is small. -/
theorem mem_of_finite (hF : IsAssignments N J F) {A : Set ZFSet.{u}} (hA : A.Finite)
    {f : ZFSet.{u} → ZFSet.{u}} (hf : ∀ x ∈ A, f x ∈ J) {X : ZFSet.{u}} (hX : X ∈ N)
    (h : ∀ k ∈ X, ∃ x ∈ A, k ∈ f x) : X ∈ J := by
  obtain ⟨Z, hZ, h1⟩ : ∃ Z ∈ J, ∀ x ∈ A, f x ⊆ Z := by
    clear h
    induction A, hA using Set.Finite.induction_on with
    | empty => exact ⟨∅, hF.empty, fun x hx ↦ hx.elim⟩
    | @insert a A _ _ ih =>
      obtain ⟨Z, hZ, h1⟩ := ih fun x hx ↦ hf x (.inr hx)
      refine ⟨Z ∪ f a, hF.union _ hZ _ (hf a (.inl rfl)), fun x hx z hz ↦
        ZFSet.mem_union.mpr ?_⟩
      rcases hx with rfl | hx
      exacts [.inr hz, .inl (h1 x hx hz)]
  exact hF.down Z hZ X hX fun k hk ↦ let ⟨x, hx, h2⟩ := h k hk; h1 x hx h2

/-- For each positive set there is an ultrafilter which contains it and no small set. -/
theorem exists_ultrafilter (hF : IsAssignments N J F) {X : ZFSet.{u}} (hX : X ∈ N)
    (hXJ : X ∉ J) : ∃ 𝒰 : Ultrafilter ZFSet.{u}, (∀ᶠ j in 𝒰, j ∈ X) ∧
      ∀ Z ∈ J, ∀ᶠ j in 𝒰, j ∉ Z := by
  let 𝒢 : Filter ZFSet.{u} :=
    { sets := {s | ∃ Z ∈ J, ∀ j ∈ X, j ∉ Z → j ∈ s}
      univ_sets := ⟨∅, hF.empty, fun _ _ _ ↦ trivial⟩
      sets_of_superset := fun ⟨Z, hZ, h⟩ hs ↦ ⟨Z, hZ, fun j h1 h2 ↦ hs (h j h1 h2)⟩
      inter_sets := fun ⟨Z, hZ, h⟩ ⟨Z', hZ', h'⟩ ↦ ⟨Z ∪ Z', hF.union _ hZ _ hZ', fun j h1 h2 ↦
        ⟨h j h1 fun h3 ↦ h2 (ZFSet.mem_union.mpr (.inl h3)),
          h' j h1 fun h3 ↦ h2 (ZFSet.mem_union.mpr (.inr h3))⟩⟩ }
  have hne : 𝒢.NeBot := by
    refine ⟨fun h ↦ ?_⟩
    obtain ⟨Z, hZ, h1⟩ : ∅ ∈ 𝒢 := h ▸ Filter.mem_bot
    exact hXJ (hF.down Z hZ X hX fun j hj ↦ by_contra fun h2 ↦ h1 j hj h2)
  refine ⟨Ultrafilter.of 𝒢, Ultrafilter.of_le 𝒢 ⟨∅, hF.empty, fun j h _ ↦ h⟩, fun Z hZ ↦
    Ultrafilter.of_le 𝒢 ⟨Z, hZ, fun j _ h ↦ h⟩⟩

end IsAssignments

/-- Hits are visible in the model. -/
theorem strikes_iff (hi : IsIndexing O e) {W γ : ZFSet.{u}} (hW : W ⊆ O) (hγ : γ ∈ O) :
    Strikes e h {x | x ∈ W} γ ↔ HitsAt ZFSet.omega O e h O W γ := by
  rw [hitsAt_iff hi hγ]
  refine exists_congr fun η ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ ⟨fun h1 ζ hζ h2 h3 ↦ ⟨hζ, fun h4 ↦ (h1 ζ h4 h2).not_gt h3⟩,
      fun h1 ζ hζ h2 ↦ ?_⟩
  by_contra hlt
  exact (h1 ζ (hW hζ) h2 (not_le.mp hlt)).2 hζ

variable {C : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Some condition with first coordinate `t` forces the elements of finite sets into the set with
table `Y`, so that `K` works. -/
def StemCover (N : Set ZFSet.{u}) [TransitiveModel N]
    (C : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (F Y t K : ZFSet.{u}) : Prop :=
  ∀ β ∈ aleph1In N, ∃ T ∈ finSubsetsIn N (aleph1In N),
    (∀ γ ∈ T, ∃ φ ∈ F, ZFSet.pair (ZFSet.pair t φ) γ ∈ Y) ∧ C K T β

private theorem definable_stemCover (hC : Definable3 N C) (hF : F ∈ N) (hY : Y ∈ N) :
    Definable2 N (StemCover N C F Y) := by
  have hO := aleph1In_mem (M := N)
  have hFin := finSubsetsIn_mem hO
  unfold StemCover
  zfdef [hC]

/-- A finite set that works at a stem still works at its immediate successors outside
one member of the ideal. The graph `f` records extensions of the stem by members of `X`. -/
def KeepsStemCover (N : Set ZFSet.{u}) [TransitiveModel N]
    (C : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (J F : ZFSet.{u}) : Prop :=
  ∀ {Y}, Y ∈ N → (∀ p ∈ ZFSet.prod natSeqs F, ∀ q ∈ ZFSet.prod natSeqs F, ∀ i,
    ZFSet.pair q p ∈ laverLe F → ZFSet.pair p i ∈ Y → ZFSet.pair q i ∈ Y) →
    ∀ {K w X}, K ∈ finSubsetsIn N (aleph1In N) → w ∈ natSeqs.{u} → StemCover N C F Y w K → X ∈ N →
      (∀ k, k ∈ X ↔ k ∈ ZFSet.omega.{u} ∧ ¬ StemCover N C F Y (snoc w k) K) →
      ∀ {f}, f ∈ N → (∀ k ∈ X, ZFSet.pair k (snoc w k) ∈ f) →
        (∀ k v, ZFSet.pair k v ∈ f → v = snoc w k) → X ∈ J

/-- Laver-Prikry forcing preserves any definable covering test that passes from a stem
to almost all immediate successors. Both finite sets in the conclusion lie in the ground model. -/
theorem IsGenExt.laver_cover
    (hX : IsGenExt N N' (ZFSet.prod natSeqs F) (laverLe F) H) (hH : ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H)
    (hF : IsAssignments N J F) (hC : Definable3 N C) (hstep : KeepsStemCover N C J F)
    (hc : ∀ {S}, S ∈ N → IsStationaryIn N S → ∃ K ∈ finSubsetsIn N (aleph1In N),
      ∀ β ∈ aleph1In N, ∃ T ∈ finSubsetsIn N (aleph1In N), T ⊆ S ∧ C K T β) :
    ∀ S ∈ N', IsStationaryIn N' S → ∃ K ∈ finSubsetsIn N (aleph1In N),
      ∀ β ∈ aleph1In N, ∃ T ∈ finSubsetsIn N (aleph1In N), T ⊆ S ∧ C K T β := by
  intro S hS hSs
  have hO := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hFin := finSubsetsIn_mem hO
  have hFN := hF.mem
  have hFS := natSeqs_mem (V := N)
  have h1 := hX.aleph1_eq
  have hN := hX.subset_model
  obtain ⟨G, hG, hGm⟩ := hH
  obtain ⟨Y, hY, hT⟩ := hX.exists_table hS
  have hgood := definable_stemCover hC hFN hY
  -- finite sets which work at the finite sequences where this is possible
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := N) (I := natSeqs)
    (B := finSubsetsIn N (aleph1In N)) (P := fun t K ↦
      (∃ L ∈ finSubsetsIn N (aleph1In N), StemCover N C F Y t L) → StemCover N C F Y t K) hFS hFin
    (by zfdef [hgood]) fun t _ ↦ by
      by_cases h : ∃ L ∈ finSubsetsIn N (aleph1In N), StemCover N C F Y t L
      · obtain ⟨L, hL, h2⟩ := h
        exact ⟨L, hL, fun _ ↦ h2⟩
      · obtain ⟨L, hL, -⟩ :=
          exists_mem_finSubsetsIn hO (Set.finite_empty (α := ZFSet.{u})) fun _ h ↦ h.elim
        exact ⟨L, hL, fun h' ↦ (h h').elim⟩
  have hfF := isFunction_of_isFunc hff
  have hfp {t K : ZFSet.{u}} (ht : t ∈ natSeqs.{u}) : ZFSet.pair t K ∈ f ↔ K = apply f t :=
    ⟨fun h ↦ (apply_eq_of_mem hfF h).symm, fun h ↦ h ▸ pair_apply_mem hfF
      ((dom_eq_of_isFunc hff).symm ▸ ht)⟩
  let sn := ZFSet.pairSep (fun z v ↦ ∃ r ∈ natSeqs.{u}, ∃ k ∈ ZFSet.omega.{u}, z = ZFSet.pair r k ∧
    v = snoc r k) (ZFSet.prod natSeqs ZFSet.omega) natSeqs
  have hsn : sn ∈ N := pairSep_mem ((((PureDelta0.bex.{u} 2 (PureDelta0.bex 4
    ((PureDelta0.isPair 1 0 2).and (PureDelta0.isSnoc 1 0 3)))).toDefinable2 (M := N)
      [natSeqs, ZFSet.omega] (by simp [hFS, hw])).of_iff fun _ _ ↦ Iff.rfl)) (prod_mem hFS hw) hFS
  have hsnm {r k v : ZFSet.{u}} (hr : r ∈ natSeqs.{u}) (hk : k ∈ ZFSet.omega.{u}) :
      ZFSet.pair (ZFSet.pair r k) v ∈ sn ↔ v = snoc r k := by
    refine pair_mem_pairSep.trans ⟨?_, ?_⟩
    · rintro ⟨-, -, r', -, k', -, h2, h3⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      exact h3
    · rintro rfl
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hk⟩, snoc_mem_finSeqs hr hk, r, hr, k, hk, rfl, rfl⟩
  -- the values to be avoided
  let φs := ZFSet.pairSep (fun r k ↦ ∃ t ∈ natSeqs.{u}, t ⊆ r ∧ ∃ K ∈ finSubsetsIn N (aleph1In N),
    ZFSet.pair t K ∈ f ∧ StemCover N C F Y r K ∧ ∃ v ∈ natSeqs, ZFSet.pair (ZFSet.pair r k) v ∈ sn ∧
      ¬ StemCover N C F Y v K) natSeqs ZFSet.omega
  have hφsN : φs ∈ N := pairSep_mem (by zfdef [hgood]) hFS hw
  have hφsm {t r k : ZFSet.{u}} (ht : t ∈ natSeqs) (hr : r ∈ natSeqs) (hk : k ∈ ZFSet.omega.{u})
      (htr : t ⊆ r) (h2 : StemCover N C F Y r (apply f t)) (h3 : ZFSet.pair r k ∉ φs) :
      StemCover N C F Y (snoc r k) (apply f t) := by
    by_contra h4
    exact h3 (pair_mem_pairSep.mpr ⟨hr, hk, t, ht, htr, _, apply_mem_codomain hff ht,
      (hfp ht).mpr rfl, h2, _, snoc_mem_finSeqs hr hk, (hsnm hr hk).mpr rfl, h4⟩)
  have hφs : φs ∈ F := by
    refine (hF.mem_iff _).mpr ⟨hφsN, Filling.pairSep_subset, fun r hr ↦ ?_⟩
    have hrN := trans hFS hr
    let Bad (t : ZFSet.{u}) := ZFSet.sep (fun k ↦ StemCover N C F Y r (apply f t) ∧
      ∃ v ∈ natSeqs.{u}, ZFSet.pair (ZFSet.pair r k) v ∈ sn ∧
        ¬ StemCover N C F Y v (apply f t)) ZFSet.omega
    have hBad (t : ZFSet.{u}) (ht : t ∈ natSeqs.{u}) : Bad t ∈ J := by
      have hKF := apply_mem_codomain hff ht
      have hKN := mem_of_mem_finSubsetsIn hO hKF
      have hBN : Bad t ∈ N := sep_mem_of_definable (by zfdef [hgood]) hw
      by_cases hg : StemCover N C F Y r (apply f t)
      · refine hstep hY hT.mono hKF hr hg hBN (fun k ↦ ?_)
          (f := ZFSet.pairSep (fun k v ↦ ZFSet.pair (ZFSet.pair r k) v ∈ sn) ZFSet.omega natSeqs)
          (pairSep_mem (by zfdef) hw hFS) (fun k hk ↦ ?_) fun k v hv ↦ ?_
        · refine ZFSet.mem_sep.trans (and_congr_right fun hk ↦ ⟨fun ⟨_, v, _, h2, h3⟩ ↦
            (hsnm hr hk).mp h2 ▸ h3, fun h2 ↦ ⟨hg, _, snoc_mem_finSeqs hr hk,
              (hsnm hr hk).mpr rfl, h2⟩⟩)
        · have hk := (ZFSet.mem_sep.mp hk).1
          exact pair_mem_pairSep.mpr ⟨hk, snoc_mem_finSeqs hr hk, (hsnm hr hk).mpr rfl⟩
        · obtain ⟨hk, -, h2⟩ := pair_mem_pairSep.mp hv
          exact (hsnm hr hk).mp h2
      · have : Bad t = ∅ := (ZFSet.eq_empty _).mpr fun k hk ↦ hg (ZFSet.mem_sep.mp hk).2.1
        exact this ▸ hF.empty
    refine hF.mem_of_finite (finite_initial hr) (f := Bad) (fun t ht ↦ hBad t ht.1)
      (sep_mem_of_definable (by zfdef) hw) fun k hk ↦ ?_
    obtain ⟨hk, hp⟩ := ZFSet.mem_sep.mp hk
    obtain ⟨-, -, t, ht, htr, K, -, h2, h3⟩ := pair_mem_pairSep.mp hp
    obtain rfl := (hfp ht).mp h2
    exact ⟨t, ⟨ht, htr⟩, ZFSet.mem_sep.mpr ⟨hk, h3⟩⟩
  have hle {s φ t ψ : ZFSet.{u}} := @pair_mem_laverLe F φ ψ s t
  -- a condition which avoids these values
  obtain ⟨p₁, hp₁, h2⟩ := hX.meets_dense (Φ := fun p ↦ ∃ t ∈ natSeqs.{u}, ∃ φ ∈ F,
    p = ZFSet.pair t φ ∧ φs ⊆ φ) (by zfdef) fun q hq ↦ by
      obtain ⟨t, ht, φ, hφ, rfl⟩ := ZFSet.mem_prod.mp hq
      have h3 := hF.union_mem hφ hφs
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨ht, h3⟩, (hle ht h3 ht hφ).mpr (.of_subset fun z hz ↦
        ZFSet.mem_union.mpr (.inl hz)), t, ht, _, h3, rfl, fun z hz ↦ ZFSet.mem_union.mpr (.inr hz)⟩
  obtain ⟨t₁, ht₁, φ₁, hφ₁, rfl, hφ₁s⟩ := h2
  -- a finite sequence for which stationarily many ordinals are forced into the set
  have hFS' := hN hFS
  have hFN' := hN hFN
  have hY' := hN hY
  have hL' := hN hX.R_mem
  have hp₁' := hN (trans hX.P_mem (hX.subset _ hp₁))
  have hcnt : IsCountableIn N' natSeqs := isCountableIn_finSeqs_omega
  obtain ⟨t₂, ht₂, hs₂⟩ := hSs.press_countable hS hFS' hcnt (R := fun t γ ↦ ∃ φ ∈ F,
    ZFSet.pair t φ ∈ G ∧ ZFSet.pair (ZFSet.pair t φ) (ZFSet.pair t₁ φ₁) ∈ laverLe F ∧
      ZFSet.pair (ZFSet.pair t φ) γ ∈ Y) (by zfdef) fun γ hγ ↦ by
      have hγ1 := h1 ▸ hSs.1 hγ
      obtain ⟨q, hq, hqY⟩ := (hT.mem_iff γ hγ1).mp hγ
      obtain ⟨r, hr, h3, h4⟩ := hX.directed q hq _ hp₁
      have hrP := hX.subset r hr
      have h5 := hT.mono q (hX.subset q hq) r hrP γ h3 hqY
      obtain ⟨t, ht, φ, hφ, rfl⟩ := ZFSet.mem_prod.mp hrP
      exact ⟨t, ht, φ, hφ, (hGm _).mpr hr, h4, h5⟩
  have ht₂N := trans hFS ht₂
  obtain ⟨γ₀, hγ₀, -⟩ := hs₂.2 _ aleph1In_mem ⟨fun _ h ↦ h, fun α hα ↦
    ⟨_, succ_mem_aleph1 hα, ZFSet.mem_insert _ _⟩, fun α hα _ _ ↦ hα⟩
  obtain ⟨-, φ₂, hφ₂, hp₂, hle₂, -⟩ := ZFSet.mem_sep.mp hγ₀
  have hp₂ := (hGm _).mp hp₂
  have hle₂ := (hle ht₂ hφ₂ ht₁ hφ₁).mp hle₂
  have hK := apply_mem_codomain hff ht₂
  have hKN := mem_of_mem_finSubsetsIn hO hK
  have hg₂ : StemCover N C F Y t₂ (apply f t₂) := by
    refine hfs t₂ ht₂ ?_
    obtain ⟨K, hK, hw⟩ := hc
      (S := ZFSet.sep (fun γ ↦ ∃ φ ∈ F, ZFSet.pair (ZFSet.pair t₂ φ) γ ∈ Y) (aleph1In N))
      (sep_mem_of_definable (by zfdef) hO) (isStationaryIn_down hN h1 hs₂ (fun γ hγ ↦ by
        have hγ1 := h1 ▸ hs₂.1 hγ
        obtain ⟨-, φ, hφ, -, -, h3⟩ := ZFSet.mem_sep.mp hγ
        exact ZFSet.mem_sep.mpr ⟨hγ1, φ, hφ, h3⟩) ZFSet.sep_subset)
    exact ⟨K, hK, fun β hβ ↦ let ⟨T, hT, hTS, h3⟩ := hw β hβ
      ⟨T, hT, fun γ hγ ↦ (ZFSet.mem_sep.mp (hTS hγ)).2, h3⟩⟩
  have hgt {t φ : ZFSet.{u}} (ht : t ∈ natSeqs.{u}) (hal : ALe t φ t₂ φ₂) :
      StemCover N C F Y t (apply f t₂) := by
    have h3 : t₂ ⊆ t → (∀ r ∈ natSeqs.{u}, ∀ k ∈ ZFSet.omega.{u}, t₂ ⊆ r → snoc r k ⊆ t →
        ZFSet.pair r k ∉ φ₂) → StemCover N C F Y t (apply f t₂) := by
      refine fs_induction (Q := fun t ↦ t₂ ⊆ t → (∀ r ∈ natSeqs.{u}, ∀ k ∈ ZFSet.omega.{u}, t₂ ⊆ r →
        snoc r k ⊆ t → ZFSet.pair r k ∉ φ₂) → StemCover N C F Y t (apply f t₂)) (fun h3 _ ↦ ?_)
        (fun r hr k hk ih h3 h4 ↦ ?_) ht
      · have : t₂ = ∅ := (ZFSet.eq_empty _).mpr fun x hx ↦ ZFSet.notMem_empty x (h3 hx)
        rw [this] at hg₂ ⊢
        exact hg₂
      · rcases (subset_snoc_iff ht₂ hr hk).mp h3 with h5 | h5
        · exact h5 ▸ hg₂
        · exact hφsm ht₂ hr hk h5 (ih h5 fun r' hr' k' hk' h6 h7 ↦
            h4 r' hr' k' hk' h6 (h7.trans (subset_snoc r k)))
              fun h6 ↦ h4 r hr k hk h5 (fun _ h ↦ h) (hle₂.2.1 (hφ₁s h6))
    exact h3 hal.1 hal.2.2
  refine ⟨apply f t₂, hK, fun β hβ ↦ ?_⟩
  have hβN := trans hO hβ
  suffices h : ∃ q ∈ H, ∃ T ∈ finSubsetsIn N (aleph1In N),
      (∀ γ ∈ T, ZFSet.pair q γ ∈ Y) ∧ C (apply f t₂) T β by
    obtain ⟨q, hq, T, hTf, h3, h4⟩ := h
    exact ⟨T, hTf, fun γ hγ ↦ (hT.mem_iff γ (subset_of_mem_finSubsetsIn hO hTf hγ)).mpr
      ⟨q, hq, h3 γ hγ⟩, h4⟩
  refine (hX.meets_below (Φ := fun q ↦ ∃ T ∈ finSubsetsIn N (aleph1In N),
    (∀ γ ∈ T, ZFSet.pair q γ ∈ Y) ∧ C (apply f t₂) T β)
    (by zfdef [hC, DefTerm.apply]) hp₂ (fun q hq hqp ↦ ?_)).imp
      fun _ h ↦ ⟨h.1, h.2.2⟩
  obtain ⟨t, ht, φ, hφ, rfl⟩ := ZFSet.mem_prod.mp hq
  obtain ⟨T, hTf, h3, h4⟩ := hgt ht ((hle ht hφ ht₂ hφ₂).mp hqp) β hβ
  choose! g hgF hgY using h3
  obtain ⟨ψ, hψ, h5, h6⟩ := hF.exists_finite_union (finite_of_mem_finSubsetsIn hO hTf) (f :=
    g) hgF hφ
  have hψP := ZFSet.pair_mem_prod.mpr ⟨ht, hψ⟩
  exact ⟨_, hψP, (hle ht hψ ht hφ).mpr (.of_subset h5), T, hTf, fun γ hγ ↦
    hT.mono _ (ZFSet.pair_mem_prod.mpr ⟨ht, hgF γ hγ⟩) _ hψP γ
      ((hle ht hψ ht (hgF γ hγ)).mpr (.of_subset (h6 γ hγ))) (hgY γ hγ), h4⟩

/-- If `K` works at a finite sequence, then it works at almost all immediate successors. -/
private theorem one_step (hF : IsAssignments N J F) (hpos : HasPositiveLimits N e h J)
    (hi : IsIndexing (aleph1In N) e) (he : e ∈ N) (hh : h ∈ N) (hY : Y ∈ N)
    (hmono : ∀ p ∈ ZFSet.prod natSeqs F, ∀ q ∈ ZFSet.prod natSeqs F,
      ∀ i, ZFSet.pair q p ∈ laverLe F →
      ZFSet.pair p i ∈ Y → ZFSet.pair q i ∈ Y) {K X : ZFSet.{u}}
    (hK : K ∈ N) (hw : w ∈ natSeqs.{u}) (hg : StemCover N (CovIn N (aleph1In N) e h) F Y w K)
    (hX : X ∈ N) (hXm : ∀ k, k ∈ X ↔ k ∈ ZFSet.omega.{u} ∧
      ¬ StemCover N (CovIn N (aleph1In N) e h) F Y (snoc w k) K)
    {f : ZFSet.{u}} (hf : f ∈ N) (hfm : ∀ k ∈ X, ZFSet.pair k (snoc w k) ∈ f)
    (hfu : ∀ k v, ZFSet.pair k v ∈ f → v = snoc w k) : X ∈ J := by
  by_contra hXJ
  have hO := aleph1In_mem (M := N)
  have hωN := omega_mem (M := N)
  have hPO := powersetIn_mem hO
  have hFN := hF.mem
  have hFS := natSeqs_mem (V := N)
  have hsn {k : ZFSet.{u}} (hk : k ∈ X) : snoc w k ∈ natSeqs :=
    snoc_mem_finSeqs hw ((hXm k).mp hk).1
  -- traces which are not covered
  obtain ⟨g, hgN, hgf, hgs⟩ := exists_selector_of_definable (M := N) (I := X)
    (B := powersetIn N (aleph1In N)) (P := fun k W ↦ (∀ γ ∈ aleph1In N,
      HitsAt ZFSet.omega (aleph1In N) e h (aleph1In N) W γ → γ ∈ W) ∧ (∃ β ∈ aleph1In N, β ∈ W) ∧
        (∀ η ∈ K, η ∉ W) ∧ ∀ v ∈ natSeqs.{u}, ZFSet.pair k v ∈ f → ∀ γ ∈ aleph1In N, ∀ φ ∈ F,
          ZFSet.pair (ZFSet.pair v φ) γ ∈ Y →
            ¬ HitsAt ZFSet.omega (aleph1In N) e h (aleph1In N) W γ)
    hX hPO (by unfold HitsAt; zfdef) fun k hk ↦ by
      have hng := ((hXm k).mp hk).2
      have hsnN := trans hFS (hsn hk)
      unfold StemCover at hng
      push Not at hng
      obtain ⟨β, hβ, hn⟩ := hng
      obtain ⟨W, hW, hW1, hWt, hβW, hWK, hWS⟩ := exists_trace hi he hh hK
        (S := ZFSet.sep (fun γ ↦ ∃ φ ∈ F, ZFSet.pair (ZFSet.pair (snoc w k) φ) γ ∈ Y) (aleph1In N))
        (sep_mem_of_definable (by zfdef) hO) ZFSet.sep_subset hβ fun ⟨T, hT, hTS, hTc⟩ ↦
          hn T hT (fun γ hγ ↦ (ZFSet.mem_sep.mp (hTS hγ)).2) hTc
      refine ⟨W, (mem_powersetIn hO).mpr ⟨hW, hW1⟩, fun γ hγ hs ↦
        hWt.mem_of_hits γ hγ ((strikes_iff hi hW1 hγ).mpr hs), ⟨β, hβ, hβW⟩, hWK,
        fun v _ hv γ hγ φ hφ hp hs ↦ hWS γ (ZFSet.mem_sep.mpr ⟨hγ, φ, hφ, hfu k v hv ▸ hp⟩)
          ((strikes_iff hi hW1 hγ).mpr hs)⟩
  have hgF := isFunction_of_isFunc hgf
  let V := ZFSet.pairSep (fun k η ↦ ∃ W ∈ powersetIn N (aleph1In N), ZFSet.pair k W ∈ g ∧ η ∈ W)
    X (aleph1In N)
  have hV : V ∈ N := pairSep_mem (by zfdef) hX hO
  have hg1 {k : ZFSet.{u}} (hk : k ∈ X) : apply g k ⊆ aleph1In N :=
    ((mem_powersetIn hO).mp (apply_mem_codomain hgf hk)).2
  have hVm {k η : ZFSet.{u}} (hk : k ∈ X) : ZFSet.pair k η ∈ V ↔ η ∈ apply g k := by
    refine pair_mem_pairSep.trans ⟨fun ⟨_, _, W, _, h1, h2⟩ ↦
      apply_eq_of_mem hgF h1 ▸ h2, fun h1 ↦ ⟨hk, hg1 hk h1, _, apply_mem_codomain hgf hk,
        pair_apply_mem hgF ((dom_eq_of_isFunc hgf).symm ▸ hk), h1⟩⟩
  have hVs {k : ZFSet.{u}} (hk : k ∈ X) : {x | ZFSet.pair k x ∈ V} = {x | x ∈ apply g k} :=
    Set.ext fun _ ↦ hVm hk
  have hseq : IsTraceSeq N e h X V := ⟨fun k hk ↦ hVs hk ▸ ⟨fun x hx ↦ hg1 hk hx,
    fun γ hγ hs ↦ (hgs k hk).1 γ hγ ((strikes_iff hi (hg1 hk) hγ).mp hs)⟩,
    fun k hk ↦ let ⟨β, _, hβ⟩ := (hgs k hk).2.1; ⟨β, (hVm hk).mpr hβ⟩⟩
  obtain ⟨β, hβ, hβJ⟩ := hpos X hX (fun k hk ↦ ((hXm k).mp hk).1) hXJ V hV hseq
  have hβN := trans hO hβ
  obtain ⟨𝒰, h1, h2⟩ := hF.exists_ultrafilter (sep_mem_of_definable (by zfdef) hX) hβJ
  have h1X : ∀ᶠ j in 𝒰, j ∈ X := h1.mono fun j hj ↦ (ZFSet.mem_sep.mp hj).1
  have hWt := isTrace_limitSet hi.finiteToOne (h1X.mono fun j hj ↦ hseq.trace j hj)
  obtain ⟨T, hT, hTY, hTc⟩ := hg β hβ
  have hT1 := subset_of_mem_finSubsetsIn hO hT
  rcases coversBy_apply ((covIn_iff hi hO hT1 hβ).mp hTc) hWt
    (h1.mono fun j hj ↦ (ZFSet.mem_sep.mp hj).2) with ⟨η, hη, hηW⟩ | ⟨γ, hγ, hs⟩
  · obtain ⟨j, hj, hjη⟩ := (h1X.and hηW).exists
    exact (hgs j hj).2.2.1 η hη ((hVm hj).mp hjη)
  · have hγ1 := hT1 hγ
    obtain ⟨φ, hφ, hφγ⟩ := hTY γ hγ
    have h3 := eventually_hits_of_limitSet hi.finiteToOne
      (h1X.mono fun j hj ↦ (hseq.trace j hj).subset) hγ1 hs
    obtain ⟨j, ⟨hj, hjs⟩, hjφ⟩ :=
      ((h1X.and h3).and (h2 _ (((hF.mem_iff φ).mp hφ).2.2 w hw))).exists
    have hjw := ((hXm j).mp hj).1
    have hle := (pair_mem_laverLe (hsn hj) hφ hw hφ).mpr
      (.step hw hjw fun h4 ↦ hjφ (ZFSet.mem_sep.mpr ⟨hjw, h4⟩))
    refine (hgs j hj).2.2.2 _ (hsn hj) (hfm j hj) γ hγ1 φ hφ
      (hmono _ (ZFSet.pair_mem_prod.mpr ⟨hw, hφ⟩) _ (ZFSet.pair_mem_prod.mpr ⟨hsn hj, hφ⟩) γ hle
        hφγ) ((strikes_iff hi (hg1 hj) hγ1).mp ?_)
    have hjs : Strikes e h {x | ZFSet.pair j x ∈ V} γ := hjs
    rwa [hVs hj] at hjs

/-- Laver-Prikry forcing with an ideal for which traces have positive limits keeps the covering
property. -/
theorem IsGenExt.laver_stationaryCoveringIn
    (hX : IsGenExt N N' (ZFSet.prod natSeqs F) (laverLe F) H) (hH : ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H)
    (hF : IsAssignments N J F) (hpos : HasPositiveLimits N e h J)
    (hi : IsIndexing (aleph1In N) e) (he : e ∈ N) (hh : h ∈ N)
    (hc : StationaryCoveringIn N e h) : StationaryCoveringIn N' e h := by
  have hstep : KeepsStemCover N (CovIn N (aleph1In N) e h) J F := by
    intro Y hY hm K w X hK hw hg hX hXm f hf hfm hfu
    exact one_step hF hpos hi he hh hY hm (mem_of_mem_finSubsetsIn aleph1In_mem hK)
      hw hg hX hXm hf hfm hfu
  intro S hS hSs
  obtain ⟨K, hK, hw⟩ := hX.laver_cover hH hF (definable_covIn he hh) hstep
    (hc.exists_works hi) S hS hSs
  rw [hX.aleph1_eq]
  refine ⟨K, fin_up hX.subset_model aleph1In_mem hK, fun β hβ ↦ ?_⟩
  obtain ⟨T, hT, hTS, hTc⟩ := hw β hβ
  exact ⟨T, fin_up hX.subset_model aleph1In_mem hT, hTS,
    (covIn_iff hi aleph1In_mem (subset_of_mem_finSubsetsIn aleph1In_mem hT) hβ).mp hTc⟩

end TopologyByExample.IndependentSplitting
