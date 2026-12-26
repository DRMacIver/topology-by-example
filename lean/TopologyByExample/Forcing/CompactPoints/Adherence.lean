/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.Components
public import TopologyByExample.Forcing.FarRelationRows.GoodSets
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.NoNewReals.Chain
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Closures in a countably compact family of points

Let `R` be a relation of being far between sets of natural numbers in a transitive model. We
consider a family of ultrafilters, called points, with an arbitrary index set `I`, such that every
sequence of points has a cluster point in the family. The closure of a set of points is defined by
means of `R`.

* `PointFamily`: the relation and the family; `PointList`: the case of the index set `ω₁`.
* `Adh V R k c P`: the ultrafilter `P` is in the closure of the set `c` of points.
* `PointFamily.exists_common`: a point which belongs to countably many sets closed under limits of
  countable subsets and is inside countably many given sets.
* `PointFamily.not_noFree`: a recursion of length `ω₁` which gives a free sequence of pairs.
* `PointFamily.exists_countable`: if there is no free sequence and an ultrafilter is in the closure
  of a set `D` of points which is closed under limits of its countable subsets, then it is in the
  closure of a countable subset of `D`.
* `PointFamily.exists_lower`: countably many decreasing countable sets of points with a given
  ultrafilter in their closures have a lower bound of the same kind, inside countably many given
  sets around the ultrafilter.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel TreePoset FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I R k : ZFSet.{u}}
variable {A C D E F N T W W' X a c d g v w x z α β δ η ξ : ZFSet.{u}} {P : ZFSet.{u} → Prop}

/-- The sets with the property `P` form an ultrafilter of the model. -/
structure IsUltra (V : Set ZFSet.{u}) [TransitiveModel V] (P : ZFSet.{u} → Prop) : Prop where
  /-- Members are nonempty. -/
  nonempty : ∀ {W}, P W → ∃ n, n ∈ W
  /-- Intersections of two members are members. -/
  inter : ∀ {W W'}, P W → P W' → P (W ∩ W')
  /-- Larger sets are members. -/
  up : ∀ {W W'}, P W → W' ∈ reals V → W ⊆ W' → P W'
  /-- One of each set and its complement is a member. -/
  ultra : ∀ {W}, W ∈ reals V → P W ∨ P (co W)

/-- The relation `R` of being far and a family `k` of ultrafilters with indices in `I`, called
points. Each sequence of points has a cluster point in the family, and a countable set of points is
dense. -/
structure PointFamily (V : Set ZFSet.{u}) [TransitiveModel V] (I R k : ZFSet.{u}) : Prop
    extends FarRel V R where
  /-- The empty set is far from the set of all natural numbers. -/
  far_empty : Far R ∅ ZFSet.omega
  /-- The index set belongs to the model. -/
  idx_mem : I ∈ V
  /-- The family of points belongs to the model. -/
  filt_mem : k ∈ V
  /-- The points consist of sets of natural numbers. -/
  filt_sub : k ⊆ ZFSet.prod I (reals V)
  /-- The points are ultrafilters. -/
  isUltra : ∀ {ξ}, ξ ∈ I → IsUltra V (In k ξ)
  /-- Each sequence of points has a cluster point. -/
  cluster : ∀ f ∈ V, ZFSet.IsFunc ZFSet.omega I f → ∃ ξ ∈ I,
    ∀ A ∈ reals V, ∀ a ∈ reals V, Far R A a → In k ξ a →
      ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧ ¬ In k (apply f n) A
  /-- Some countable set of points is dense. -/
  dense : ∃ E ∈ V, E ⊆ I ∧ IsCountableIn V E ∧
    ∀ A ∈ reals V, (∀ η ∈ E, In k η A) → ∀ a ∈ reals V, Far R A a → a = ∅

/-- A list `k` of `ω₁` points, with respect to the relation `R` of being far. -/
abbrev PointList (V : Set ZFSet.{u}) [TransitiveModel V] (R k : ZFSet.{u}) : Prop :=
  PointFamily V (aleph1In V) R k

/-- The ultrafilter given by `P` is in the closure of the set `c` of points. -/
@[expose] def Adh (V : Set ZFSet.{u}) [TransitiveModel V] (R k c : ZFSet.{u})
    (P : ZFSet.{u} → Prop) : Prop :=
  ∀ A ∈ reals V, (∀ η ∈ c, In k η A) → ∀ a ∈ reals V, P a → ¬ Far R A a

/-- The point with number `ξ` contains no set far from `W`, so it is in the closure of `W`. -/
@[expose] def Deep (V : Set ZFSet.{u}) [TransitiveModel V] (R k ξ W : ZFSet.{u}) : Prop :=
  ∀ A ∈ reals V, Far R A W → ¬ In k ξ A

theorem Adh.mono (h : Adh V R k c P) (hs : c ⊆ d) : Adh V R k d P :=
  fun A hA hd ↦ h A hA fun η hη ↦ hd η (hs hη)

private theorem inter_left {a b : ZFSet.{u}} : a ∩ b ⊆ a := fun _ h ↦ (ZFSet.mem_inter.mp h).1

private theorem inter_right {a b : ZFSet.{u}} : a ∩ b ⊆ b := fun _ h ↦ (ZFSet.mem_inter.mp h).2

private theorem definable_true :
    DefinablePred V fun _ : ℕ → ZFSet.{u} ↦ True :=
  (DefinablePred.eq' (.var 0) (.var 0)).of_iff fun _ _ ↦ by simp

/-- The values of a definable function on a countable set form a countable set. -/
theorem image_countable {F : ZFSet.{u} → ZFSet.{u}} {Q : ZFSet.{u} → Prop} (hQ : Definable1 V Q)
    (hF : Definable2 V fun y x ↦ y = F x) (hFV : ∀ x ∈ V, F x ∈ V) (hA : A ∈ V)
    (hc : IsCountableIn V A) (hE : E ∈ V) :
    ZFSet.sep (fun y ↦ ∃ x ∈ A, Q x ∧ y = F x) E ∈ V ∧
      IsCountableIn V (ZFSet.sep (fun y ↦ ∃ x ∈ A, Q x ∧ y = F x) E) := by
  have hd : Definable1 V fun y ↦ ∃ x ∈ A, Q x ∧ y = F x := by
    refine .bex' (.const hA) (.and (hQ.app (.var 0)) ?_)
    exact Definable2.app (P := fun y x ↦ y = F x) hF (.var 1) (.var 0)
  have hm : ZFSet.sep (fun y ↦ ∃ x ∈ A, Q x ∧ y = F x) E ∈ V := sep_mem_of_definable hd hE
  obtain ⟨B, hB, hBc, h⟩ := NoNewReals.exists_countable_image (P := fun x y ↦ y = F x)
    (Definable2.app (P := fun y x ↦ y = F x) hF (.var 1) (.var 0)) hA hc fun x hx ↦
      ⟨F x, ⟨hFV x (trans hA hx), rfl⟩, fun y hy ↦ hy.2⟩
  refine ⟨hm, isCountableIn_of_subset hm hB (fun y hy ↦ ?_) hBc⟩
  obtain ⟨hyE, x, hx, -, he⟩ := ZFSet.mem_sep.mp hy
  exact (h y).mpr ⟨trans hE hyE, x, hx, he⟩

namespace PointFamily

variable (S : PointFamily V I R k)

include S

theorem in_reals (h : In k ξ W) : ξ ∈ I ∧ W ∈ reals V :=
  ZFSet.pair_mem_prod.mp (S.filt_sub h)

/-! ### Closures -/

theorem definable_adh : Definable2 V fun c ξ ↦ Adh V R k c (In k ξ) := by
  have h1 := S.rel_mem
  have h2 := S.filt_mem
  have h3 := reals_mem (V := V)
  unfold Adh In Far
  zfdef

theorem definable_adh_set (hz : z ∈ V) : Definable1 V fun c ↦ Adh V R k c (· ∈ z) := by
  have h1 := S.rel_mem
  have h2 := S.filt_mem
  have h3 := reals_mem (V := V)
  unfold Adh In Far
  zfdef

theorem definable_deep : Definable2 V (Deep V R k) := by
  have h1 := S.rel_mem
  have h2 := S.filt_mem
  have h3 := reals_mem (V := V)
  unfold Deep In Far
  zfdef

/-- An ultrafilter does not contain two far sets. -/
theorem not_far (hP : IsUltra V P) (hA : A ∈ reals V) (ha : a ∈ reals V) (h : P A) (h' : P a) :
    ¬ Far R A a := fun hf ↦ by
  obtain ⟨n, hn⟩ := hP.nonempty (hP.inter h h')
  obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hn
  exact S.far.2.1 A hA a ha hf n h1 h2

theorem adh_self (hη : η ∈ I) (h : η ∈ c) : Adh V R k c (In k η) :=
  fun _ hA hc _ ha hP ↦ S.not_far (S.isUltra hη) hA ha (hc η h) hP

/-- The closure of a set contains the closures of its subsets. -/
theorem adh_trans (hd : d ⊆ I) (h : ∀ η ∈ d, Adh V R k c (In k η))
    (h' : Adh V R k d P) : Adh V R k c P := fun A hA hc a ha hP hf ↦ by
  obtain ⟨D, hD, h1, h2⟩ := S.between hA ha hf
  refine h' (co D) (co_mem hD) (fun η hη ↦ ?_) a ha hP h2
  exact ((S.isUltra (hd hη)).ultra hD).resolve_left fun hn ↦ h η hη A hA hc D hD hn h1

/-- The closure of a union of two sets. -/
theorem adh_union (hc : c ⊆ I) (hd : d ⊆ I) (hP : IsUltra V P)
    (h : Adh V R k (c ∪ d) P) : Adh V R k c P ∨ Adh V R k d P := by
  by_contra! hno
  obtain ⟨h1, h2⟩ := hno
  unfold Adh at h1 h2
  push Not at h1 h2
  obtain ⟨A, hA, hAc, a, ha, haP, hf⟩ := h1
  obtain ⟨A', hA', hAd, a', ha', haP', hf'⟩ := h2
  have hi := inter_reals ha ha'
  have hu := union_reals hA hA'
  refine h _ hu (fun η hη ↦ ?_) _ hi (hP.inter haP haP')
    (S.union hA hA' hi (S.mono_right hA hi ha inter_left hf)
      (S.mono_right hA' hi ha' inter_right hf'))
  rcases ZFSet.mem_union.mp hη with hη | hη
  · exact (S.isUltra (hc hη)).up (hAc η hη) hu fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  · exact (S.isUltra (hd hη)).up (hAd η hη) hu fun _ h ↦ ZFSet.mem_union.mpr (.inr h)

/-- The closure of the empty set is empty. -/
theorem not_adh_empty (hP : IsUltra V P) : ¬ Adh V R k ∅ P := fun h ↦ by
  have he : (∅ : ZFSet.{u}) ∈ reals V := mem_reals.mpr ⟨empty_mem V, ZFSet.empty_subset _⟩
  refine h ∅ he (fun η hη ↦ (ZFSet.notMem_empty _ hη).elim) _ omega_reals ?_ S.far_empty
  refine (hP.ultra omega_reals).resolve_right fun h' ↦ ?_
  obtain ⟨n, hn⟩ := hP.nonempty h'
  exact (mem_co.mp hn).2 (mem_co.mp hn).1

/-- A set of points with an ultrafilter in its closure meets each set around the ultrafilter. -/
theorem exists_in_of_adh (hc : c ⊆ I) (h : Adh V R k c (· ∈ z)) (hW : W ∈ reals V)
    (hWz : Around V R z W) : ∃ η ∈ c, In k η W := by
  by_contra! hno
  obtain ⟨F, hF, hFz, hf⟩ := hWz
  exact h (co W) (co_mem hW) (fun η hη ↦ ((S.isUltra (hc hη)).ultra hW).resolve_left (hno η hη)) F
    hF hFz hf

/-- The ultrafilters in the closure of a set of points deep in `W` are deep in `W`. -/
theorem deep_of_adh (hc : c ⊆ I) (h : ∀ η ∈ c, Deep V R k η W) (hW : W ∈ reals V)
    (hξ : Adh V R k c (In k ξ)) : Deep V R k ξ W := fun A hA hf hξA ↦ by
  obtain ⟨D, hD, h1, h2⟩ := S.between hA hW hf
  exact hξ D hD (fun η hη ↦ ((S.isUltra (hc hη)).ultra hD).resolve_right
    (h η hη _ (co_mem hD) h2)) A hA hξA (S.symm hA hD h1)

/-! ### Common points -/

/-- **Common points.** Let `Y v`, for `v` in a countable ordinal, be decreasing sets of points which
are closed under limits of countable subsets, and suppose that each `Y v` has points in all sets of
a family closed under finite intersections. Then there is a point in all sets `Y v` which is deep in
countably many given sets of the family. -/
theorem exists_common (hδ : δ ∈ aleph1In V) (h0 : ∃ v, v ∈ δ) {Y : ZFSet.{u} → ZFSet.{u} → Prop}
    (hY : Definable2 V Y) (hYa : ∀ w ∈ δ, ∀ v ∈ w, ∀ ξ ∈ I, Y w ξ → Y v ξ)
    (hYc : ∀ v ∈ δ, ∀ c ∈ V, c ⊆ I → IsCountableIn V c → (∀ η ∈ c, Y v η) →
      ∀ ξ ∈ I, Adh V R k c (In k ξ) → Y v ξ) {Z : ZFSet.{u} → Prop}
    (hZ : ∀ W ∈ reals V, ∀ W' ∈ reals V, Z W → Z W' → Z (W ∩ W'))
    (h : ∀ v ∈ δ, ∀ W ∈ reals V, Z W → ∃ ξ ∈ I, Y v ξ ∧ In k ξ W) (hN : N ∈ V)
    (hNs : N ⊆ reals V) (hNc : IsCountableIn V N) (hN0 : ∃ W, W ∈ N) (hNZ : ∀ W ∈ N, Z W) :
    ∃ ξ ∈ I, (∀ v ∈ δ, Y v ξ) ∧ ∀ W ∈ N, Deep V R k ξ W := by
  have h1 := S.idx_mem
  have hω := omega_mem (M := V)
  have hδV := trans aleph1In_mem hδ
  have hδo := isOrdinal_aleph1In.mem hδ
  obtain ⟨v₀, hv₀⟩ := h0
  obtain ⟨W₀, hW₀⟩ := hN0
  obtain ⟨s, hs, hsf, hss⟩ := hasSurjectionIn_of_hasInjectionIn hδV hω hv₀
    (isCountableIn_of_mem_aleph1In hδ)
  obtain ⟨t, ht, htf, hts⟩ := hasSurjectionIn_of_hasInjectionIn hN hω hW₀ hNc
  have hsv {i} (hi : i ∈ ZFSet.omega) : apply s i ∈ δ := apply_mem_codomain hsf hi
  have htv {i} (hi : i ∈ ZFSet.omega) : apply t i ∈ N := apply_mem_codomain htf hi
  -- finitely many requirements
  have hfin (m : ℕ) : ∃ v ∈ δ, ∃ W ∈ reals V, Z W ∧
      ∀ i ∈ zfNat m, apply s i ⊆ v ∧ W ⊆ apply t i := by
    induction m with
    | zero => exact ⟨v₀, hv₀, W₀, hNs hW₀, hNZ _ hW₀, fun i hi ↦ (ZFSet.notMem_empty _ hi).elim⟩
    | succ m ih =>
      obtain ⟨v, hv, W, hW, hWZ, hi⟩ := ih
      have hm := zfNat_mem_omega.{u} m
      have hWm := htv hm
      have hW' := inter_reals hW (hNs hWm)
      have hZ' := hZ W hW _ (hNs hWm) hWZ (hNZ _ hWm)
      obtain ⟨u, hu, h1, h2⟩ : ∃ u ∈ δ, v ⊆ u ∧ apply s (zfNat m) ⊆ u := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hδo.mem hv) (hδo.mem (hsv hm)) with h | h | h
        · exact ⟨_, hsv hm, (hδo.mem (hsv hm)).isTransitive _ h, fun _ h ↦ h⟩
        · exact ⟨v, hv, fun _ h ↦ h, h ▸ fun _ h ↦ h⟩
        · exact ⟨v, hv, fun _ h ↦ h, (hδo.mem hv).isTransitive _ h⟩
      refine ⟨u, hu, _, hW', hZ', fun i hi' ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hi' with rfl | hi'
      · exact ⟨h2, inter_right⟩
      · exact ⟨fun _ h ↦ h1 ((hi i hi').1 h), fun _ h ↦ (hi i hi').2 (inter_left h)⟩
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hω h1
    (P := fun n ξ ↦ ∀ i ∈ n, Y (apply s i) ξ ∧ ZFSet.pair ξ (apply t i) ∈ k)
    (.ball' (.var 0) (.and (hY.app (defTerm_apply hs (.var 0)) (.var 2))
      (.mem' (.pair (.var 2) (defTerm_apply ht (.var 0))) (.const S.filt_mem)))) fun n hn ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨v, hv, W, hW, hWZ, hi⟩ := hfin m
      obtain ⟨ξ, hξ, hξY, hξW⟩ := h v hv W hW hWZ
      refine ⟨ξ, hξ, fun i him ↦ ⟨?_, ?_⟩⟩
      all_goals have hiω := isOrdinal_omega.isTransitive _ hn him
      · rcases ZFSet.IsOrdinal.mem_trichotomous (hδo.mem (hsv hiω)) (hδo.mem hv) with h | h | h
        · exact hYa v hv _ h ξ hξ hξY
        · exact h ▸ hξY
        · exact (ZFSet.mem_irrefl _ ((hi i him).1 h)).elim
      · exact (S.isUltra hξ).up hξW (hNs (htv hiω)) (hi i him).2
  obtain ⟨ξ, hξ, hcl⟩ := S.cluster f hf hff
  refine ⟨ξ, hξ, fun v hv ↦ ?_, fun W hW A hA hAW hξA ↦ ?_⟩
  · obtain ⟨i, hi, hiv⟩ := hss v hv
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hsf) hiv
    obtain ⟨hc, hcc⟩ := image_countable (Q := fun n ↦ i ∈ n) (.mem' (.const (trans hω hi)) (.var 0))
      (definable_apply hf) (fun _ h ↦ apply_mem hf h) hω isCountableIn_omega h1
    refine hYc _ hv _ hc ZFSet.sep_subset hcc (fun η hη ↦ ?_) ξ hξ fun A hA hAc a ha hξa hf' ↦ ?_
    · obtain ⟨-, n, hn, hin, rfl⟩ := ZFSet.mem_sep.mp hη
      exact (hfs n hn i hin).1
    · obtain ⟨n, hn, hin, hnA⟩ := hcl A hA a ha hf' hξa i hi
      exact hnA (hAc _ (ZFSet.mem_sep.mpr ⟨apply_mem_codomain hff hn, n, hn, hin, rfl⟩))
  · obtain ⟨i, hi, hiv⟩ := hts W hW
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc htf) hiv
    obtain ⟨n, hn, hin, hnA⟩ := hcl _ (hNs hW) A hA (S.symm hA (hNs hW) hAW) hξA i hi
    exact hnA (hfs n hn i hin).2

/-! ### Free sequences -/

/-- **A criterion for free sequences.** -/
theorem isFreeSequenceOn {L : Set ZFSet.{u}} {A B : ZFSet.{u}}
    (hA : ZFSet.IsFunc (aleph1In V) (reals V) A) (hB : ZFSet.IsFunc (aleph1In V) (reals V) B)
    (hR : ∀ ξ ∈ aleph1In V, Far R (apply A ξ) (apply B ξ))
    (h : ∀ η ∈ aleph1In V, ∃ x ∈ I, ∀ ξ ∈ aleph1In V,
      (ξ ⊆ η → In k x (apply B ξ)) ∧ (η ∈ ξ → In k x (apply A ξ))) :
    IsFreeSequenceOn L (aleph1In V) (reals V) ZFSet.omega R A B := by
  have hfin {s : ZFSet.{u}} (h : ∃ n ∈ ZFSet.omega.{u}, HasInjectionIn L s n) :
      Set.Finite {x | x ∈ s} := by
    obtain ⟨n, hn, f, -, hf, hi⟩ := h
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine CohenSymmetry.finite_relation ((Set.finite_lt_nat n).image zfNat.{u})
      (fun y x ↦ x ∈ s ∧ ZFSet.pair x y ∈ f) (fun y _ x x' h h' ↦ ?_) fun x hx ↦ ?_
    · exact hi x h.1 x' h'.1 y (ZFSet.pair_mem_prod.mp (hf.1 h.2)).2 h.2 h'.2
    · obtain ⟨y, hy, -⟩ := hf.2 x hx
      have hyn := (ZFSet.pair_mem_prod.mp (hf.1 hy)).2
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hyn)
      exact ⟨_, ⟨k, zfNat_mem_iff.mp hyn, rfl⟩, hx, hy⟩
  have hp {F ξ : ZFSet.{u}} (hF : ZFSet.IsFunc (aleph1In V) (reals V) F) (hξ : ξ ∈ aleph1In V) :
      ZFSet.pair ξ (apply F ξ) ∈ F :=
    pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hξ)
  have hmeet {x : ZFSet.{u}} (hx : x ∈ I) {s : Set ZFSet.{u}} (hs : s.Finite)
      {F : ZFSet.{u} → ZFSet.{u}} (hF : ∀ ξ ∈ s, In k x (F ξ)) :
      ∃ E, In k x E ∧ ∀ ξ ∈ s, E ⊆ F ξ := by
    induction s, hs using Set.Finite.induction_on with
    | empty =>
      refine ⟨ZFSet.omega, ((S.isUltra hx).ultra omega_reals).resolve_right fun h ↦ ?_,
        fun _ h ↦ h.elim⟩
      obtain ⟨n, hn⟩ := (S.isUltra hx).nonempty h
      exact (mem_co.mp hn).2 (mem_co.mp hn).1
    | @insert y s _ _ ih =>
      obtain ⟨E, hE, h⟩ := ih fun ξ hξ ↦ hF ξ (.inr hξ)
      refine ⟨E ∩ F y, (S.isUltra hx).inter hE (hF y (.inl rfl)), fun ξ hξ ↦ ?_⟩
      rcases hξ with rfl | hξ
      · exact inter_right
      · exact fun n hn ↦ h ξ hξ (inter_left hn)
  refine ⟨hA, hB, fun ξ hξ a _ b _ ha hb ↦ ?_, fun η hη s _ t _ hs ht hsη htη ↦ ?_⟩
  · rw [← apply_eq_of_mem (isFunction_of_isFunc hA) ha,
      ← apply_eq_of_mem (isFunction_of_isFunc hB) hb]
    exact hR ξ hξ
  obtain ⟨x, hx, hxs⟩ := h η hη
  obtain ⟨E, hE, hEs⟩ := hmeet hx (hfin hs.2) (F := apply B) fun ξ hξ ↦
    (hxs ξ (hs.1 hξ)).1 (hsη ξ hξ)
  obtain ⟨E', hE', hEt⟩ := hmeet hx (hfin ht.2) (F := apply A) fun ξ hξ ↦
    (hxs ξ (ht.1 hξ)).2 (htη ξ hξ)
  obtain ⟨n, hnE⟩ := (S.isUltra hx).nonempty ((S.isUltra hx).inter hE hE')
  obtain ⟨hnE, hnE'⟩ := ZFSet.mem_inter.mp hnE
  exact ⟨n, sub_omega (S.in_reals hE).2 hnE,
    fun ξ hξ ↦ ⟨_, apply_mem_codomain hB (hs.1 hξ), hp hB (hs.1 hξ), hEs ξ hξ hnE⟩,
    fun ξ hξ ↦ ⟨_, apply_mem_codomain hA (ht.1 hξ), hp hA (ht.1 hξ), hEt ξ hξ hnE'⟩⟩

omit S in
/-- The points which are first members of the values of `g` at the numbers in `β`. -/
@[expose] noncomputable def _root_.TopologyByExample.Forcing.CompactPoints.idxs
    (I g β : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun ξ ↦ ∃ v ∈ β, True ∧ ξ = fst (apply g v)) I

omit S in
theorem idxs_countable (hI : I ∈ V) (hg : g ∈ V) (hβ : β ∈ aleph1In V) :
    idxs I g β ∈ V ∧ IsCountableIn V (idxs I g β) :=
  image_countable definable_true (Definable2.app (P := fun y x ↦ y = x)
      (DefinablePred.eq' (.var 0) (.var 1)) (.var 0) (defTerm_fst (defTerm_apply hg (.var 1))))
    (fun _ h ↦ fst_mem (apply_mem hg h)) (trans aleph1In_mem hβ)
    (isCountableIn_of_mem_aleph1In hβ) hI

private noncomputable abbrev ca (y : ZFSet.{u}) : ZFSet.{u} := fst (fst y)
private noncomputable abbrev cd (y : ZFSet.{u}) : ZFSet.{u} := snd (fst y)
private noncomputable abbrev ce (y : ZFSet.{u}) : ZFSet.{u} := fst (snd y)
private noncomputable abbrev cx (y : ZFSet.{u}) : ZFSet.{u} := snd (snd y)

omit S in
private noncomputable def states (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.prod (ZFSet.prod (reals V) (reals V)) (ZFSet.prod (reals V) X)

omit S in
private theorem mem_states {y : ZFSet.{u}} (h : y ∈ states V X) :
    ca y ∈ reals V ∧ cd y ∈ reals V ∧ ce y ∈ reals V ∧ cx y ∈ X := by
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp h
  obtain ⟨c, hc, d, hd, rfl⟩ := ZFSet.mem_prod.mp ha
  obtain ⟨e, he, f, hf, rfl⟩ := ZFSet.mem_prod.mp hb
  simp only [ca, cd, ce, cx, fst_pair, snd_pair]
  exact ⟨hc, hd, he, hf⟩

/-- **A recursion which gives a free sequence.** Let `X` be a set of pairs whose first members are
points, and let `Q` be a relation on `X`. Suppose that for each sequence of countable length in `X`
which is increasing for `Q` and has proper initial segments without `z` in the closure of their
points, `z` is not in the closure of all its points, and that the sequence can be continued by a
member of `X` whose point is deep in countably many given sets around `z`. Then there is a free
sequence of length `ω₁`. -/
theorem not_noFree (hz : z ∈ V) (hX : X ∈ V) (hX0 : ∃ x, x ∈ X)
    (hXp : ∀ x ∈ X, fst x ∈ I) {Q : ZFSet.{u} → ZFSet.{u} → Prop} (hQ : Definable2 V Q)
    (h1 : ∀ α ∈ aleph1In V, ∀ g ∈ V, ZFSet.IsFunc α X g →
      (∀ w ∈ α, ∀ v ∈ w, Q (apply g v) (apply g w)) →
      (∀ β ∈ α, ¬ Adh V R k (idxs I g β) (· ∈ z)) → ¬ Adh V R k (idxs I g α) (· ∈ z))
    (h2 : ∀ α ∈ aleph1In V, ∀ g ∈ V, ZFSet.IsFunc α X g →
      (∀ w ∈ α, ∀ v ∈ w, Q (apply g v) (apply g w)) → ∀ N ∈ V, N ⊆ reals V → IsCountableIn V N →
      (∃ W, W ∈ N) → (∀ W ∈ N, Around V R z W) →
        ∃ x ∈ X, (∀ v ∈ α, Q (apply g v) x) ∧ ∀ W ∈ N, Deep V R k (fst x) W) :
    ¬ NoFree V R := fun hF ↦ by
  have ha1 := aleph1In_mem (M := V)
  have hO := isOrdinal_aleph1In (M := V)
  have hr := reals_mem (V := V)
  have hk := S.filt_mem
  have hSt : states V X ∈ V := prod_mem (prod_mem hr hr) (prod_mem hr hX)
  obtain ⟨x₀, hx₀⟩ := hX0
  have hy₀ : ZFSet.pair (ZFSet.pair ZFSet.omega ZFSet.omega) (ZFSet.pair ZFSet.omega x₀) ∈
      states V X := ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨omega_reals, omega_reals⟩,
    ZFSet.pair_mem_prod.mpr ⟨omega_reals, hx₀⟩⟩
  have ta {n} : DefTerm V fun ρ : ℕ → ZFSet.{u} ↦ ca (ρ n) := defTerm_fst (defTerm_fst (.var n))
  have td {n} : DefTerm V fun ρ : ℕ → ZFSet.{u} ↦ cd (ρ n) := defTerm_snd (defTerm_fst (.var n))
  have te {n} : DefTerm V fun ρ : ℕ → ZFSet.{u} ↦ ce (ρ n) := defTerm_fst (defTerm_snd (.var n))
  have tx {n} : DefTerm V fun ρ : ℕ → ZFSet.{u} ↦ cx (ρ n) := defTerm_snd (defTerm_snd (.var n))
  let Step (α r y : ZFSet.{u}) : Prop :=
    (ZFSet.pair (ca y) (cd y) ∈ R ∧ ZFSet.pair (co (cd y)) (ce y) ∈ R ∧
      Around V R z (ce y) ∧ ZFSet.pair (fst (cx y)) (cd y) ∈ k) ∧
    ∀ v ∈ α, ∀ y' ∈ states V X, ZFSet.pair v y' ∈ r →
      ZFSet.pair (fst (cx y')) (ca y) ∈ k ∧ ZFSet.pair (fst (cx y)) (cd y') ∈ k ∧
        Q (cx y') (cx y)
  have hStep : Definable3 V Step :=
    .and (.and (.mem' (.pair ta td) (.const S.rel_mem)) (.and
      (.mem' (.pair (defTerm_co td) te) (.const S.rel_mem)) (.and
        ((definable_around S.toFarRel hz).app te)
        (.mem' (.pair (defTerm_fst tx) td) (.const hk)))))
      (.ball' (.var 0) (.ball' (.const hSt) (.imp (.mem' (.pair (.var 1) (.var 0)) (.var 3))
        (.and (.mem' (.pair (defTerm_fst tx) ta) (.const hk))
          (.and (.mem' (.pair (defTerm_fst tx) td) (.const hk)) (hQ.app tx tx))))))
  obtain ⟨f, hf, hstep⟩ := exists_ord_seq_of_step ha1 hO hSt hy₀ hStep
    fun α hα r hr' hrf hprev ↦ by
      have hαV := trans ha1 hα
      have hαo := hO.mem hα
      have hrF := isFunction_of_isFunc hrf
      have hrm {v} (hv : v ∈ α) : apply r v ∈ states V X := apply_mem_codomain hrf hv
      have hrp {v} (hv : v ∈ α) : ZFSet.pair v (apply r v) ∈ r :=
        pair_apply_mem hrF ((dom_eq_of_isFunc hrf).symm ▸ hv)
      have hpr {v w} (hw : w ∈ α) (hv : v ∈ w) := (hprev w hw).2 v hv _
        (hrm (hαo.isTransitive.mem_trans hv hw))
        (pair_mem_restrict.mpr ⟨hrp (hαo.isTransitive.mem_trans hv hw), hv⟩)
      obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable
        (P := fun v x ↦ x = cx (apply r v)) hαV hX
        (.eq' (.var 1) (defTerm_snd (defTerm_snd (defTerm_apply hr' (.var 0)))))
        fun v hv ↦ ⟨_, (mem_states (hrm hv)).2.2.2, rfl⟩
      have hgq : ∀ w ∈ α, ∀ v ∈ w, Q (apply g v) (apply g w) := fun w hw v hv ↦ by
        rw [hgs w hw, hgs v (hαo.isTransitive.mem_trans hv hw)]
        exact (hpr hw hv).2.2
      have hn := h1 α hα g hg hgf hgq fun β hβ h ↦ by
        have hm := mem_states (hrm hβ)
        obtain ⟨⟨h3, h4, ⟨F, hF, hFz, h5⟩, -⟩, -⟩ := hprev β hβ
        have hs := S.subset hm.2.2.1 hF h5
        have hs' := S.subset hm.2.1 hm.2.2.1 h4
        refine h _ hm.1 (fun η hη ↦ ?_) F hF hFz
          (S.mono_right hm.1 hF hm.2.1 (fun _ h ↦ hs' (hs h)) h3)
        obtain ⟨-, v, hv, -, rfl⟩ := ZFSet.mem_sep.mp hη
        rw [hgs v (hαo.isTransitive.mem_trans hv hβ)]
        exact (hpr hβ hv).1
      unfold Adh at hn
      push Not at hn
      obtain ⟨A, hA, hAg, a, ha, haz, hfar⟩ := hn
      obtain ⟨D, hD, hD1, hD2⟩ := S.between hA ha hfar
      obtain ⟨E, hE, hE1, hE2⟩ := S.between (co_mem hD) ha hD2
      obtain ⟨hN, hNc⟩ := image_countable (F := fun v ↦ ce (apply r v)) (Q := fun _ ↦ True)
        definable_true
        (DefinablePred.eq' (.var 0) (defTerm_fst (defTerm_snd (defTerm_apply hr' (.var 1)))))
        (fun _ h ↦ fst_mem (snd_mem (apply_mem hr' h))) hαV (isCountableIn_of_mem_aleph1In hα) hr
      obtain ⟨x, hx, hxQ, hxd⟩ := h2 α hα g hg hgf hgq _
        (insert_mem (trans hr hE) hN) (fun W hW ↦ by
          rcases ZFSet.mem_insert_iff.mp hW with rfl | hW
          exacts [hE, ZFSet.sep_subset hW]) (isCountableIn_insert (trans hr hE) hN hNc)
        ⟨E, ZFSet.mem_insert _ _⟩ fun W hW ↦ by
          rcases ZFSet.mem_insert_iff.mp hW with rfl | hW
          · exact ⟨a, ha, haz, hE2⟩
          · obtain ⟨-, v, hv, -, rfl⟩ := ZFSet.mem_sep.mp hW
            exact (hprev v hv).1.2.2.1
      refine ⟨ZFSet.pair (ZFSet.pair A D) (ZFSet.pair E x), ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hA, hD⟩, ZFSet.pair_mem_prod.mpr ⟨hE, hx⟩⟩, ?_,
        fun v hv y' _ hvy ↦ ?_⟩
      · simp only [ca, cd, ce, cx, fst_pair, snd_pair]
        exact ⟨hD1, hE1, ⟨a, ha, haz, hE2⟩, ((S.isUltra (hXp x hx)).ultra hD).resolve_right
          (hxd E (ZFSet.mem_insert _ _) _ (co_mem hD) hE1)⟩
      · obtain rfl := apply_eq_of_mem hrF hvy
        have hm := mem_states (hrm hv)
        simp only [ca, cd, ce, cx, fst_pair, snd_pair] at hm ⊢
        refine ⟨?_, ?_, ?_⟩
        · exact hAg _ (ZFSet.mem_sep.mpr ⟨hXp _ hm.2.2.2, v, hv, trivial, by rw [hgs v hv]⟩)
        · exact ((S.isUltra (hXp x hx)).ultra hm.2.1).resolve_right
            (hxd _ (ZFSet.mem_insert_iff.mpr (.inr (ZFSet.mem_sep.mpr
              ⟨hm.2.2.1, v, hv, trivial, rfl⟩))) _ (co_mem hm.2.1) (hprev v hv).1.2.1)
        · have := hxQ v hv
          rwa [hgs v hv] at this
  -- the free sequence
  obtain ⟨hfV, hff⟩ := (mem_funsIn ha1 hSt).mp hf
  have hfF := isFunction_of_isFunc hff
  have hfm {v} (hv : v ∈ aleph1In V) := mem_states (apply_mem_codomain hff hv)
  have hfn {v w} (hv : v ∈ aleph1In V) (hw : w ∈ v) :=
    have hw' := hO.isTransitive.mem_trans hw hv
    (hstep v hv).2 w hw _ (apply_mem_codomain hff hw') (pair_mem_restrict.mpr
      ⟨pair_apply_mem hfF ((dom_eq_of_isFunc hff).symm ▸ hw'), hw⟩)
  obtain ⟨F₁, hF₁, hFf₁, hFs₁⟩ := exists_selector_of_definable
    (P := fun v q ↦ q = ca (apply f v)) ha1 hr
    (.eq' (.var 1) (defTerm_fst (defTerm_fst (defTerm_apply hfV (.var 0)))))
    fun v hv ↦ ⟨_, (hfm hv).1, rfl⟩
  obtain ⟨F₂, hF₂, hFf₂, hFs₂⟩ := exists_selector_of_definable
    (P := fun v q ↦ q = cd (apply f v)) ha1 hr
    (.eq' (.var 1) (defTerm_snd (defTerm_fst (defTerm_apply hfV (.var 0)))))
    fun v hv ↦ ⟨_, (hfm hv).2.1, rfl⟩
  refine hF F₁ hF₁ F₂ hF₂ (S.isFreeSequenceOn hFf₁ hFf₂ (fun ξ hξ ↦ ?_) fun η hη ↦
    ⟨_, hXp _ (hfm hη).2.2.2, fun ξ hξ ↦ ⟨fun hs ↦ ?_, fun hηξ ↦ ?_⟩⟩)
  · rw [hFs₁ ξ hξ, hFs₂ ξ hξ]
    exact (hstep ξ hξ).1.1
  · rw [hFs₂ ξ hξ]
    rcases ZFSet.IsOrdinal.mem_trichotomous (hO.mem hξ) (hO.mem hη) with h | rfl | h
    · exact (hfn hη h).2.1
    · exact (hstep _ hξ).1.2.2.2
    · exact (ZFSet.mem_irrefl _ (hs h)).elim
  · rw [hFs₁ ξ hξ]
    exact (hfn hξ hηξ).1

/-- **Countable tightness.** If there is no free sequence, `D` is closed under limits of its
countable subsets and `z` is in the closure of `D`, then `z` is in the closure of a countable
subset of `D`. -/
theorem exists_countable (hF : NoFree V R) (hz : z ∈ V) (hzu : IsUltra V (· ∈ z)) (hD : D ∈ V)
    (hDs : D ⊆ I) (hDc : ∀ c ∈ V, c ⊆ D → IsCountableIn V c → ∀ ξ ∈ I,
      Adh V R k c (In k ξ) → ξ ∈ D) (hDz : Adh V R k D (· ∈ z)) :
    ∃ c ∈ V, c ⊆ D ∧ IsCountableIn V c ∧ Adh V R k c (· ∈ z) := by
  by_contra! hno
  have h0 := empty_mem V
  have hs0 : ({∅} : ZFSet.{u}) ∈ V := singleton_mem h0
  refine S.not_noFree hz (X := ZFSet.prod D {∅}) (Q := fun _ _ ↦ True) (prod_mem hD hs0) ?_
    (fun x hx ↦ ?_) definable_true (fun α hα g hg hgf _ _ ↦ ?_)
    (fun α _ g _ _ _ N hN hNs hNc hN0 hNz ↦ ?_) hF
  · by_contra! he
    obtain rfl : D = ∅ := (ZFSet.eq_empty D).mpr fun ξ hξ ↦
      he (ZFSet.pair ξ ∅) (ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.mem_singleton.mpr rfl⟩)
    exact S.not_adh_empty hzu hDz
  · obtain ⟨ξ, hξ, b, -, rfl⟩ := ZFSet.mem_prod.mp hx
    exact fst_pair ▸ hDs hξ
  · obtain ⟨h1, h2⟩ := idxs_countable S.idx_mem hg hα
    refine hno _ h1 (fun η hη ↦ ?_) h2
    obtain ⟨-, v, hv, -, rfl⟩ := ZFSet.mem_sep.mp hη
    obtain ⟨ξ, hξ, b, -, he⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hgf hv)
    rwa [he, fst_pair]
  · obtain ⟨ξ, hξ, hξD, h⟩ := S.exists_common omega_mem_aleph1In ⟨∅, ZFSet.omega_zero⟩
      (Y := fun _ ξ ↦ ξ ∈ D) (.mem' (.var 1) (.const hD)) (fun _ _ _ _ _ _ h ↦ h)
      (fun _ _ c hc _ hcc hcD ξ hξ h ↦ hDc c hc hcD hcc ξ hξ h) (Z := Around V R z)
      (fun W hW W' hW' h h' ↦ h.inter S.toFarRel (fun _ h _ h' ↦ hzu.inter h h') hW hW' h')
      (fun _ _ W hW h ↦ let ⟨η, hη, h⟩ := S.exists_in_of_adh hDs hDz hW h; ⟨η, hDs hη, hη, h⟩)
      hN hNs hNc hN0 hNz
    refine ⟨ZFSet.pair ξ ∅, ZFSet.pair_mem_prod.mpr ⟨hξD _ ZFSet.omega_zero,
      ZFSet.mem_singleton.mpr rfl⟩, fun _ _ ↦ trivial, ?_⟩
    rwa [fst_pair]

/-- **Lower bounds.** Let `T` be a sequence of countable length of countable sets of points with `z`
in their closures, such that later sets are contained in the closures of the earlier ones. If there
is no free sequence, then some countable set with `z` in its closure is contained in all these
closures, and all points in its closure are deep in countably many given sets around `z`. -/
theorem exists_lower (hF : NoFree V R) (hz : z ∈ V) (hzu : IsUltra V (· ∈ z))
    (hδ : δ ∈ aleph1In V) (h0 : ∃ v, v ∈ δ) (hT : T ∈ V)
    (hTf : ZFSet.IsFunc δ (ctbl V I) T)
    (hTa : ∀ w ∈ δ, ∀ v ∈ w, ∀ ξ ∈ apply T w, Adh V R k (apply T v) (In k ξ))
    (hTz : ∀ v ∈ δ, Adh V R k (apply T v) (· ∈ z)) (hN : N ∈ V) (hNs : N ⊆ reals V)
    (hNc : IsCountableIn V N) (hNz : ∀ W ∈ N, Around V R z W) :
    ∃ d ∈ ctbl V I, Adh V R k d (· ∈ z) ∧
      (∀ v ∈ δ, ∀ ξ ∈ d, Adh V R k (apply T v) (In k ξ)) ∧
        ∀ ξ ∈ I, Adh V R k d (In k ξ) → ∀ W ∈ N, Deep V R k ξ W := by
  have h1 := S.idx_mem
  have hr := reals_mem (V := V)
  have hTs {v} (hv : v ∈ δ) : apply T v ⊆ I :=
    ((mem_ctbl h1).mp (apply_mem_codomain hTf hv)).2.1
  have had := S.definable_adh
  have hdp := S.definable_deep
  let D := ZFSet.sep (fun ξ ↦ (∀ v ∈ δ, Adh V R k (apply T v) (In k ξ)) ∧
    ∀ W ∈ N, Deep V R k ξ W) I
  have hDd : Definable1 V fun ξ ↦ (∀ v ∈ δ, Adh V R k (apply T v) (In k ξ)) ∧
      ∀ W ∈ N, Deep V R k ξ W := by
    refine .and (.ball' (.const (trans aleph1In_mem hδ)) ?_) (.ball' (.const hN) ?_)
    · exact had.app (defTerm_apply hT (.var 0)) (.var 1)
    · exact hdp.app (.var 1) (.var 0)
  have hD : D ∈ V := sep_mem_of_definable hDd h1
  have hDs : D ⊆ I := ZFSet.sep_subset
  have hDc : ∀ c ⊆ D, ∀ ξ ∈ I, Adh V R k c (In k ξ) → ξ ∈ D := fun c hc ξ hξ h ↦
    ZFSet.mem_sep.mpr ⟨hξ, fun v hv ↦ S.adh_trans (fun _ h ↦ hDs (hc h))
      (fun η hη ↦ (ZFSet.mem_sep.mp (hc hη)).2.1 v hv) h, fun W hW ↦
        S.deep_of_adh (fun _ h ↦ hDs (hc h)) (fun η hη ↦ (ZFSet.mem_sep.mp (hc hη)).2.2 W hW)
          (hNs hW) h⟩
  obtain ⟨d, hd, hdD, hdc, hdz⟩ := S.exists_countable hF hz hzu hD hDs
    (fun c _ hc _ ↦ hDc c hc) fun A hA hAD a ha haz hfar ↦ by
      obtain ⟨D', hD', h2, h3⟩ := S.between hA ha hfar
      obtain ⟨E, hE, h4, h5⟩ := S.between (co_mem hD') ha h3
      have hEV := trans hr hE
      obtain ⟨ξ, hξ, hξT, hξN⟩ := S.exists_common hδ h0
        (Y := fun v ξ ↦ Adh V R k (apply T v) (In k ξ))
        (had.app (defTerm_apply hT (.var 0)) (.var 1))
        (fun w hw v hv ξ _ h ↦ S.adh_trans (hTs hw) (hTa w hw v hv) h)
        (fun v _ c _ hc _ h ξ _ h' ↦ S.adh_trans hc h h') (Z := Around V R z)
        (fun W hW W' hW' h h' ↦ h.inter S.toFarRel (fun _ h _ h' ↦ hzu.inter h h') hW hW' h')
        (fun v hv W hW h ↦ by
          obtain ⟨η, hη, h⟩ := S.exists_in_of_adh (hTs hv) (hTz v hv) hW h
          exact ⟨η, hTs hv hη, S.adh_self (hTs hv hη) hη, h⟩) (insert_mem hEV hN)
        (fun W hW ↦ by
          rcases ZFSet.mem_insert_iff.mp hW with rfl | hW
          exacts [hE, hNs hW]) (isCountableIn_insert hEV hN hNc) ⟨E, ZFSet.mem_insert _ _⟩
        fun W hW ↦ by
          rcases ZFSet.mem_insert_iff.mp hW with rfl | hW
          exacts [⟨a, ha, haz, h5⟩, hNz W hW]
      have hξA := hAD ξ (ZFSet.mem_sep.mpr ⟨hξ, hξT, fun W hW ↦
        hξN W (ZFSet.mem_insert_iff.mpr (.inr hW))⟩)
      exact S.not_far (S.isUltra hξ) hA hD' hξA (((S.isUltra hξ).ultra hD').resolve_right
        (hξN E (ZFSet.mem_insert _ _) _ (co_mem hD') h4)) h2
  exact ⟨d, (mem_ctbl h1).mpr ⟨hd, fun _ h ↦ hDs (hdD h), hdc⟩, hdz,
    fun v hv ξ hξ ↦ (ZFSet.mem_sep.mp (hdD hξ)).2.1 v hv,
    fun ξ hξ h ↦ (ZFSet.mem_sep.mp (hDc d hdD ξ hξ h)).2.2⟩

end PointFamily

end TopologyByExample.Forcing.CompactPoints
