/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Card
public import TopologyByExample.Forcing.PartitionForcing.Ray
public import TopologyByExample.Forcing.Sequence.Nodes
public import TopologyByExample.Forcing.Sequence.Subtrees

/-!
# Fusion of thin trees

Starting from a point in a thin tree we repeatedly pass from each point constructed so far to
that point and a new one nearby, chosen so that no coded closed set contains both. At stage `n`
there are at most `2 ^ n` points, and the trees around them lie below members of the pool which
satisfy the `n`-th requirement. The points generate a perfect tree, which is thin because no
closed set of the family contains two consecutive points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I R E D T T' e r x y y' z a a' n L L' : ZFSet.{u}}

/-- The tree `T` around `y` branches off beyond level `n`, inside the member `a` of the pool
satisfying requirement `n`. -/
private def Level (E D n T y a : ZFSet.{u}) : Prop :=
  Ray E D T y ∧ ZFSet.pair n a ∈ D ∧ T ⊆ a ∧
    ∃ t ∈ rndBinSeqs.{u}, t ⊆ y ∧ n ⊆ dom t ∧ ∀ v ∈ T, v ⊆ t ∨ t ⊆ v

private theorem Ray.trim (hE : Pool V I R E D) (h : Ray E D T y) (hT : T ∈ V) (n : ℕ) :
    ∃ T' ∈ V, T' ⊆ T ∧ ∃ a, Level E D (zfNat n) T' y a := by
  have hyf := isFunction_of_isFunc h.point
  obtain ⟨t, ht, hty, hd⟩ := exists_node h.point n
  obtain ⟨s, hs, hts, hsy, a, haD, ha⟩ := h.cones _ (zfNat_mem_omega n) t ht hty
  have haT := (hE.thin a (hE.req _ _ haD)).1
  have hsT := h.branch s hs hsy
  refine ⟨_, subtreeAt_mem hT (trans hT hsT), ZFSet.sep_subset, a,
    ⟨h.point, fun _ h' ↦ h.sub (ZFSet.mem_sep.mp h').1, ?_, ?_, ?_, ?_, ?_⟩, haD, ?_,
      s, hs, hsy, fun _ h ↦ finSeqs_subset_dom_of_subset hts (hd ▸ h),
      fun v hv ↦ (ZFSet.mem_sep.mp hv).2⟩
  · intro v hv w hw hwv
    obtain ⟨hv, hc⟩ := ZFSet.mem_sep.mp hv
    refine ZFSet.mem_sep.mpr ⟨h.pre v hv w hw hwv, ?_⟩
    rcases hc with hc | hc
    · exact .inl fun _ h ↦ hc (hwv h)
    · exact node_comparable (finSeqs_isFunction (node_fin (h.sub hv))) hw hs hwv hc
  · exact fun w hw hwy ↦ ZFSet.mem_sep.mpr ⟨h.branch w hw hwy, node_comparable hyf hw hs hwy hsy⟩
  · intro u hu hny
    obtain ⟨hu, hc | hc⟩ := ZFSet.mem_sep.mp hu
    · exact (hny fun _ h ↦ hsy (hc h)).elim
    obtain ⟨r, hr, hur, hrT, hv⟩ := h.off u hu hny
    refine ⟨r, hr, hur, fun v hvr ↦ ZFSet.mem_sep.mpr ⟨hrT hvr, ?_⟩, hv⟩
    rcases hv v hvr with h' | h'
    · exact node_comparable (finSeqs_isFunction (node_fin (h.sub hu))) (h.sub (hrT hvr)) hs h' hc
    · exact .inr fun _ h ↦ h' (hc h)
  · intro w hw hwy
    rcases node_comparable hyf hw hs hwy hsy with hws | hsw
    · obtain ⟨u, hu, hsu, hn⟩ := h.split s hs hsy
      exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, .inr hsu⟩, fun _ h ↦ hsu (hws h), hn⟩
    · obtain ⟨u, hu, hwu, hn⟩ := h.split w hw hwy
      exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, .inr fun _ h ↦ hwu (hsw h)⟩, hwu, hn⟩
  · intro m hm w hw hwy
    obtain ⟨s', hs', hws, hsy', b, hb, hb'⟩ := h.cones m hm w hw hwy
    exact ⟨s', hs', hws, hsy', b, hb, fun v hv ↦ hb' v (ZFSet.mem_sep.mp hv).1⟩
  · intro v hv
    obtain ⟨hv, hc | hc⟩ := ZFSet.mem_sep.mp hv
    · exact haT.prefix_mem (ha s hsT fun _ h ↦ h) (node_fin (h.sub hv)) hc
    · exact ha v hv hc

/-- The successor keeping the point. -/
private def Keep (E D n T y T' y' a' : ZFSet.{u}) : Prop :=
  T' ⊆ T ∧ y' = y ∧ Level E D n T' y' a'

/-- The successor with a new point. -/
private def Leave (I R E D n T y T' y' a' : ZFSet.{u}) : Prop :=
  T' ⊆ T ∧ y' ≠ y ∧ (∀ i ∈ I, RowBranch R i y → ¬RowBranch R i y') ∧ Level E D n T' y' a'

private theorem exists_leave (hE : Pool V I R E D) (hI : I ∈ V) (hR : R ∈ V)
    (hc : PointCountable V I R) (h : Ray E D T y) (hy : y ∈ V) (n : ℕ) :
    ∃ T' ∈ V, ∃ y' ∈ V, ∃ a', Leave I R E D (zfNat n) T y T' y' a' := by
  obtain ⟨e, he, hef, hall⟩ := hc.2 y hy h.point
  obtain ⟨u, hu, -, hny⟩ := h.split ∅ empty_mem_rndBinSeqs (ZFSet.empty_subset _)
  obtain ⟨r, hr, hur, hrT, hcomp⟩ := h.off u hu hny
  obtain ⟨T₁, hT₁, y', hy', hTr, hray, hav⟩ := exists_ray hE hI hR he hef hr
  obtain ⟨T', hT', hs, a', hl⟩ := hray.trim hE hT₁ n
  refine ⟨T', hT', y', hy', a', fun _ h ↦ hrT (hTr (hs h)), ?_,
    fun i hi hb ↦ hav i hi (hall i hi hb), hl⟩
  rintro rfl
  have huB := h.sub hu
  obtain ⟨m, hm, -⟩ := exists_isFunc_of_mem_rndBinSeqs huB
  obtain ⟨t, ht, hty, hd⟩ := exists_node h.point m
  have := hcomp t (hTr (hray.branch t ht hty))
  exact hny fun _ h ↦ hty (subset_of_comparable huB ht this.symm (hm ▸ hd ▸ fun _ h ↦ h) h)

private theorem definable_ray (hE : E ∈ V) (hD : D ∈ V)
    (hreq : ∀ n a, ZFSet.pair n a ∈ D → a ∈ E) : Definable2 V (Ray E D) := by
  have hb : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have h : Definable2 V fun T y ↦ IsPoint y ∧ T ⊆ rndBinSeqs.{u} ∧
      (∀ v ∈ T, ∀ w ∈ rndBinSeqs.{u}, w ⊆ v → w ∈ T) ∧
      (∀ t ∈ rndBinSeqs.{u}, t ⊆ y → t ∈ T) ∧
      (∀ u ∈ T, ¬u ⊆ y → ∃ r ∈ E, u ∈ r ∧ r ⊆ T ∧ ∀ v ∈ r, v ⊆ u ∨ u ⊆ v) ∧
      (∀ t ∈ rndBinSeqs.{u}, t ⊆ y → ∃ u ∈ T, t ⊆ u ∧ ¬u ⊆ y) ∧
      ∀ n ∈ ZFSet.omega.{u}, ∀ t ∈ rndBinSeqs.{u}, t ⊆ y → ∃ s ∈ rndBinSeqs.{u},
        t ⊆ s ∧ s ⊆ y ∧ ∃ a ∈ E, ZFSet.pair n a ∈ D ∧ ∀ v ∈ T, s ⊆ v → v ∈ a := by
    zfdef
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨a, b, c, d, e, f, g⟩ ↦ ⟨a, b, c, d, e, f,
    fun n hn t ht hty ↦ ?_⟩, fun h ↦ ⟨h.point, h.sub, h.pre, h.branch,
      h.off, h.split, fun n hn t ht hty ↦ ?_⟩⟩
  · obtain ⟨s, hs, h₁, h₂, a, -, ha⟩ := g n hn t ht hty
    exact ⟨s, hs, h₁, h₂, a, ha⟩
  · obtain ⟨s, hs, h₁, h₂, a, ha⟩ := h.cones n hn t ht hty
    exact ⟨s, hs, h₁, h₂, a, hreq _ _ ha.1, ha⟩

private theorem definable_keep (hD : D ∈ V) (hR : Definable2 V (Ray E D)) :
    DefinablePred V (fun ρ ↦ Keep E D (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)) := by
  have hb : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  unfold Keep Level
  zfdef [hR]

private theorem definable_leave (hI : I ∈ V) (hR : R ∈ V) (hD : D ∈ V)
    (hray : Definable2 V (Ray E D)) :
    DefinablePred V (fun ρ ↦ Leave I R E D (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)) := by
  have hb : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have hr := definable_rowBranch hR
  unfold Leave Level
  zfdef [hray, hr]

/-- The code of a triple. -/
private abbrev tri (T y a : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair T (ZFSet.pair y a)

/-- A relation between coded triples. -/
private def Coded (Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (B C E n x z : ZFSet.{u}) : Prop :=
  ∃ T ∈ B, ∃ y ∈ C, ∃ a ∈ E, x = tri T y a ∧ ∃ T' ∈ B, ∃ y' ∈ C, ∃ a' ∈ E, z = tri T' y' a' ∧
    ∃ m ∈ ZFSet.omega.{u}, m = insert n n ∧ Q m T y T' y' a'

private theorem definable_coded
    {Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    {B C : ZFSet.{u}} (hB : B ∈ V) (hC : C ∈ V) (hE : E ∈ V)
    (hQ : DefinablePred V (fun ρ ↦ Q (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5))) :
    Definable3 V (Coded Q B C E) := by
  have hQ' := (hQ.reindex (fun | 0 => 0 | 1 => 6 | 2 => 5 | 3 => 3 | 4 => 2 | _ => 1)).of_iff
    (Q := fun ρ ↦ Q (ρ 0) (ρ 6) (ρ 5) (ρ 3) (ρ 2) (ρ 1)) fun _ _ ↦ Iff.rfl
  unfold Coded
  zfdef
  exact hQ'

/-- The transition between consecutive finite sets of triples. -/
private def Trans (K S : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (X P n L L' : ZFSet.{u}) :
    Prop :=
  ∃ g ∈ P, ∃ h ∈ P, ZFSet.IsFunc L X g ∧ ZFSet.IsFunc L X h ∧
    (∀ x ∈ L, ∀ z ∈ X, (ZFSet.pair x z ∈ g → K n x z) ∧ (ZFSet.pair x z ∈ h → S n x z)) ∧
    ∀ z ∈ X, z ∈ L' ↔ ∃ x ∈ L, ZFSet.pair x z ∈ g ∨ ZFSet.pair x z ∈ h

private theorem definable_trans {K S : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {X P : ZFSet.{u}}
    (hK : Definable3 V K) (hS : Definable3 V S) (hX : X ∈ V) (hP : P ∈ V) :
    Definable3 V (Trans K S X P) := by
  unfold Trans
  zfdef [hK, hS]

/-- What the fusion produces, level by level. -/
private structure Levels (V : Set ZFSet.{u}) [TransitiveModel V] (I R E D r f : ZFSet.{u})
    (L : ℕ → ZFSet.{u}) (B C : ZFSet.{u}) : Prop where
  code : ∀ n, ∀ x ∈ L n, ∃ T ∈ B, ∃ y ∈ C, ∃ a ∈ E, x = tri T y a
  level : ∀ n T y a, tri T y a ∈ L n → Level E D (zfNat n) T y a
  keep : ∀ n T y a, tri T y a ∈ L n → ∃ T' a', T' ⊆ T ∧ tri T' y a' ∈ L (n + 1)
  leave : ∀ n T y a, tri T y a ∈ L n → ∃ T' y' a', T' ⊆ T ∧ y' ≠ y ∧
    (∀ i ∈ I, RowBranch R i y → ¬RowBranch R i y') ∧ tri T' y' a' ∈ L (n + 1)
  back : ∀ n T' y' a', tri T' y' a' ∈ L (n + 1) → ∃ T y a, T' ⊆ T ∧ tri T y a ∈ L n
  init : ∃ T y a, tri T y a ∈ L 0
  bound : ∀ T y a, tri T y a ∈ L 0 → T ⊆ r
  card : ∀ n, Set.encard {x | x ∈ L n} ≤ 2 ^ n
  mem : f ∈ V
  isFunc : IsFunction f
  entry : ∀ n, ZFSet.pair (zfNat n) (ZFSet.pair (L n) ∅) ∈ f

private theorem exists_levels (hE : Pool V I R E D) (hI : I ∈ V) (hR : R ∈ V)
    (hc : PointCountable V I R) (hr : r ∈ E) :
    ∃ L f, Levels V I R E D r f L (powersetIn V rndBinSeqs.{u})
      (powersetIn V (ZFSet.prod ZFSet.omega (zfNat 2))) := by
  let B := powersetIn V rndBinSeqs.{u}
  let W := ZFSet.prod ZFSet.omega.{u} (zfNat 2)
  let C := powersetIn V W
  have hbV : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have hWV : W ∈ V := prod_mem omega_mem (trans omega_mem (zfNat_mem_omega 2))
  have hB : B ∈ V := powersetIn_mem hbV
  have hC : C ∈ V := powersetIn_mem hWV
  have hEV := hE.mem
  let X := ZFSet.prod B (ZFSet.prod C E)
  have hX : X ∈ V := prod_mem hB (prod_mem hC hEV)
  let P := powersetIn V (ZFSet.prod X X)
  have hP : P ∈ V := powersetIn_mem (prod_mem hX hX)
  have hray := definable_ray hEV hE.req_mem hE.req
  have hK := definable_coded hB hC hEV (definable_keep hE.req_mem hray)
  have hS := definable_coded hB hC hEV (definable_leave hI hR hE.req_mem hray)
  have hmem {n T y a} (hT : T ∈ V) (hy : y ∈ V) (h : Level E D n T y a) :
      T ∈ B ∧ y ∈ C ∧ a ∈ E :=
    ⟨(mem_powersetIn hbV).mpr ⟨hT, h.1.sub⟩, (mem_powersetIn hWV).mpr ⟨hy, h.1.point.1⟩,
      hE.req _ _ h.2.1⟩
  have hBV {T} (h : T ∈ B) : T ∈ V := trans hB h
  have hCV {y} (h : y ∈ C) : y ∈ V := trans hC h
  have hzero : IsPoint (ZFSet.prod ZFSet.omega.{u} {∅}) := by
    refine ⟨fun z hz ↦ ?_, fun a ha ↦ ⟨∅, ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mpr rfl⟩,
      fun b hb ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hb).2⟩⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mp hb ▸ empty_mem_zfNat_two⟩
  obtain ⟨e, he, hef, -⟩ := hc.2 _ (prod_mem omega_mem (singleton_mem (empty_mem V))) hzero
  obtain ⟨T₁, hT₁, y₀, hy₀, hTr, hray₀, -⟩ := exists_ray hE hI hR he hef hr
  obtain ⟨T₀, hT₀, hTT, a₀, hl₀⟩ := hray₀.trim hE hT₁ 0
  have hx₀ : tri T₀ y₀ a₀ ∈ X := by
    obtain ⟨h₁, h₂, h₃⟩ := hmem hT₀ hy₀ hl₀
    exact ZFSet.pair_mem_prod.mpr ⟨h₁, ZFSet.pair_mem_prod.mpr ⟨h₂, h₃⟩⟩
  have hdef : DefinablePred V (fun ρ ↦ Trans (Coded (Keep E D) B C E) (Coded (Leave I R E D) B C E)
      X P (ρ 0) (ρ 1) (ρ 3)) :=
    ((definable_trans hK hS hX hP).reindex (fun | 0 => 0 | 1 => 1 | _ => 3)).of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨f, hf, hF, L, o, hL0, -, hfL, hs⟩ := partial_sequence (powersetIn_mem hX)
    (singleton_mem (empty_mem V))
    ((mem_powersetIn hX).mpr ⟨singleton_mem (trans hX hx₀), fun z hz ↦
      ZFSet.mem_singleton.mp hz ▸ hx₀⟩) (ZFSet.mem_singleton.mpr rfl)
    (R := fun n a _ c _ ↦ Trans (Coded (Keep E D) B C E) (Coded (Leave I R E D) B C E) X P n a c)
    hdef
  have hLo (n : ℕ) : L n ∈ powersetIn V X ∧ o n = ∅ := by
    have h := apply_mem_codomain hF (zfNat_mem_omega n)
    rw [hfL] at h
    exact ⟨(ZFSet.pair_mem_prod.mp h).1, ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h).2⟩
  have hLX (n : ℕ) : L n ⊆ X := ((mem_powersetIn hX).mp (hLo n).1).2
  have hLV (n : ℕ) : L n ∈ V := ((mem_powersetIn hX).mp (hLo n).1).1
  have hcode (n : ℕ) (x) (hx : x ∈ L n) : ∃ T ∈ B, ∃ y ∈ C, ∃ a ∈ E, x = tri T y a := by
    obtain ⟨T, hT, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hLX n hx)
    obtain ⟨y, hy, a, ha, rfl⟩ := ZFSet.mem_prod.mp hw
    exact ⟨T, hT, y, hy, a, ha, rfl⟩
  have hinj {T y a T' y' a' : ZFSet.{u}} (h : tri T y a = tri T' y' a') :
      T = T' ∧ y = y' ∧ a = a' := by
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp h
    exact ⟨h₁, ZFSet.pair_inj.mp h₂⟩
  have hexists (n : ℕ) (hl : ∀ T y a, tri T y a ∈ L n → Level E D (zfNat n) T y a) :
      ∃ c ∈ powersetIn V X, ∃ d ∈ ({∅} : ZFSet.{u}),
        Trans (Coded (Keep E D) B C E) (Coded (Leave I R E D) B C E) X P (zfNat n) (L n) c := by
    have hn : zfNat.{u} n ∈ V := trans omega_mem (zfNat_mem_omega n)
    obtain ⟨g, hg, hgF, hgs⟩ := exists_selector_of_definable (hLV n) hX
      (P := Coded (Keep E D) B C E (zfNat n)) (((hK.reindex (fun | 0 => 0 | 1 => 1 | _ => 2)).spec
        hn).of_iff fun _ _ ↦ Iff.rfl) fun x hx ↦ by
      obtain ⟨T, hT, y, hy, a, ha, rfl⟩ := hcode n x hx
      obtain ⟨T', hT', hs, a', hl'⟩ := (hl T y a hx).1.trim hE (hBV hT) (n + 1)
      obtain ⟨h₁, h₂, h₃⟩ := hmem hT' (hCV hy) hl'
      exact ⟨tri T' y a', ZFSet.pair_mem_prod.mpr ⟨h₁, ZFSet.pair_mem_prod.mpr ⟨h₂, h₃⟩⟩,
        T, hT, y, hy, a, ha, rfl, T', h₁, y, h₂, a', h₃, rfl, _, zfNat_mem_omega (n + 1), rfl,
        hs, rfl, hl'⟩
    obtain ⟨h, hh, hhF, hhs⟩ := exists_selector_of_definable (hLV n) hX
      (P := Coded (Leave I R E D) B C E (zfNat n))
      (((hS.reindex (fun | 0 => 0 | 1 => 1 | _ => 2)).spec
        hn).of_iff fun _ _ ↦ Iff.rfl) fun x hx ↦ by
      obtain ⟨T, hT, y, hy, a, ha, rfl⟩ := hcode n x hx
      obtain ⟨T', hT', y', hy', a', hl'⟩ :=
        exists_leave hE hI hR hc (hl T y a hx).1 (hCV hy) (n + 1)
      obtain ⟨h₁, h₂, h₃⟩ := hmem hT' hy' hl'.2.2.2
      exact ⟨tri T' y' a', ZFSet.pair_mem_prod.mpr ⟨h₁, ZFSet.pair_mem_prod.mpr ⟨h₂, h₃⟩⟩,
        T, hT, y, hy, a, ha, rfl, T', h₁, y', h₂, a', h₃, rfl, _, zfNat_mem_omega (n + 1), rfl,
        hl'⟩
    have hsub {g : ZFSet.{u}} (hg : g ∈ V) (hgF : ZFSet.IsFunc (L n) X g) : g ∈ P := by
      refine (mem_powersetIn (prod_mem hX hX)).mpr ⟨hg, fun z hz ↦ ?_⟩
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hgF.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hLX n ha, hb⟩
    have hLn := hLV n
    refine ⟨ZFSet.sep (fun z ↦ ∃ x ∈ L n, ZFSet.pair x z ∈ g ∨ ZFSet.pair x z ∈ h) X,
      (mem_powersetIn hX).mpr ⟨sep_mem_of_definable (by zfdef) hX, ZFSet.sep_subset⟩, ∅,
      ZFSet.mem_singleton.mpr rfl, g, hsub hg hgF, h, hsub hh hhF, hgF, hhF, fun x hx z _ ↦
        ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩, fun z hz ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦
          ZFSet.mem_sep.mpr ⟨hz, h⟩⟩⟩
    · exact apply_eq_of_mem (isFunction_of_isFunc hgF) hz ▸ hgs x hx
    · exact apply_eq_of_mem (isFunction_of_isFunc hhF) hz ▸ hhs x hx
  have hlevel (n : ℕ) : ∀ T y a, tri T y a ∈ L n → Level E D (zfNat n) T y a := by
    induction n with
    | zero =>
      intro T y a h
      rw [hL0] at h
      obtain ⟨rfl, rfl, rfl⟩ := hinj (ZFSet.mem_singleton.mp h)
      exact hl₀
    | succ n ih =>
      intro T y a hz
      obtain ⟨g, -, h, -, -, -, hgh, hz'⟩ := hs n (hexists n ih)
      obtain ⟨x, hx, hxz | hxz⟩ := (hz' _ (hLX _ hz)).mp hz
      · obtain ⟨T₁, -, y₁, -, a₁, -, rfl, T₂, -, y₂, -, a₂, -, h', m, -, rfl, hQ⟩ :=
          (hgh x hx _ (hLX _ hz)).1 hxz
        obtain ⟨rfl, rfl, rfl⟩ := hinj h'
        exact hQ.2.2
      · obtain ⟨T₁, -, y₁, -, a₁, -, rfl, T₂, -, y₂, -, a₂, -, h', m, -, rfl, hQ⟩ :=
          (hgh x hx _ (hLX _ hz)).2 hxz
        obtain ⟨rfl, rfl, rfl⟩ := hinj h'
        exact hQ.2.2.2
  have hN (n : ℕ) := hs n (hexists n (hlevel n))
  clear hs hexists
  refine ⟨L, f, hcode, hlevel, ?_, ?_, ?_, ⟨T₀, y₀, a₀, hL0 ▸ ZFSet.mem_singleton.mpr rfl⟩, ?_, ?_,
    hf, isFunction_of_isFunc hF, fun n ↦ (hLo n).2 ▸ hfL n ▸ pair_apply_mem
      (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ zfNat_mem_omega n)⟩
  · intro n T y a hx
    obtain ⟨g, -, h, -, hgF, -, hgh, hz'⟩ := hN n
    obtain ⟨z, hz, -⟩ := hgF.2 _ hx
    have hzX := (ZFSet.pair_mem_prod.mp (hgF.1 hz)).2
    obtain ⟨T₁, -, y₁, -, a₁, -, h', T₂, -, y₂, -, a₂, -, rfl, m, -, rfl, hQ⟩ :=
      (hgh _ hx _ hzX).1 hz
    obtain ⟨rfl, rfl, rfl⟩ := hinj h'
    exact ⟨T₂, a₂, hQ.1, hQ.2.1 ▸ (hz' _ hzX).mpr ⟨_, hx, .inl hz⟩⟩
  · intro n T y a hx
    obtain ⟨g, -, h, -, -, hhF, hgh, hz'⟩ := hN n
    obtain ⟨z, hz, -⟩ := hhF.2 _ hx
    have hzX := (ZFSet.pair_mem_prod.mp (hhF.1 hz)).2
    obtain ⟨T₁, -, y₁, -, a₁, -, h', T₂, -, y₂, -, a₂, -, rfl, m, -, rfl, hQ⟩ :=
      (hgh _ hx _ hzX).2 hz
    obtain ⟨rfl, rfl, rfl⟩ := hinj h'
    exact ⟨T₂, y₂, a₂, hQ.1, hQ.2.1, hQ.2.2.1, (hz' _ hzX).mpr ⟨_, hx, .inr hz⟩⟩
  · intro n T y a hz
    obtain ⟨g, -, h, -, -, -, hgh, hz'⟩ := hN n
    obtain ⟨x, hx, hxz | hxz⟩ := (hz' _ (hLX _ hz)).mp hz
    · obtain ⟨T₁, -, y₁, -, a₁, -, rfl, T₂, -, y₂, -, a₂, -, h', m, -, rfl, hQ⟩ :=
        (hgh x hx _ (hLX _ hz)).1 hxz
      obtain ⟨rfl, rfl, rfl⟩ := hinj h'
      exact ⟨_, _, _, hQ.1, hx⟩
    · obtain ⟨T₁, -, y₁, -, a₁, -, rfl, T₂, -, y₂, -, a₂, -, h', m, -, rfl, hQ⟩ :=
        (hgh x hx _ (hLX _ hz)).2 hxz
      obtain ⟨rfl, rfl, rfl⟩ := hinj h'
      exact ⟨_, _, _, hQ.1, hx⟩
  · intro T y a h
    rw [hL0] at h
    obtain ⟨rfl, rfl, rfl⟩ := hinj (ZFSet.mem_singleton.mp h)
    exact fun _ h ↦ hTr (hTT h)
  · intro n
    induction n with
    | zero =>
      have : {x | x ∈ L 0} = {tri T₀ y₀ a₀} := by ext z; rw [hL0]; exact ZFSet.mem_singleton
      rw [this, Set.encard_singleton, pow_zero]
    | succ n ih =>
      obtain ⟨g, -, h, -, hgF, hhF, -, hz'⟩ := hN n
      have hsub : {x | x ∈ L (n+1)} ⊆ apply g '' {x | x ∈ L n} ∪ apply h '' {x | x ∈ L n} := by
        intro z hz
        obtain ⟨x, hx, hxz | hxz⟩ := (hz' _ (hLX _ hz)).mp hz
        · exact .inl ⟨x, hx, apply_eq_of_mem (isFunction_of_isFunc hgF) hxz⟩
        · exact .inr ⟨x, hx, apply_eq_of_mem (isFunction_of_isFunc hhF) hxz⟩
      calc _ ≤ _ := Set.encard_le_encard hsub
        _ ≤ _ := Set.encard_union_le _ _
        _ ≤ 2 ^ n + 2 ^ n := add_le_add ((Set.encard_image_le _ _).trans ih)
          ((Set.encard_image_le _ _).trans ih)
        _ = 2 ^ (n + 1) := by rw [pow_succ, mul_two]

omit [TransitiveModel V] in
/-- If finitely many trees cover a perfect tree, one of them contains a cone of it. -/
theorem exists_cone {T : ZFSet.{u}} (hT : IsSacksTree V T) {K : Set ZFSet.{u}}
    (hK : K.Finite) (hpre : ∀ S ∈ K, ∀ v ∈ S, ∀ w ∈ rndBinSeqs.{u}, w ⊆ v → w ∈ S)
    (hc : ∀ u ∈ T, ∃ S ∈ K, u ∈ S) : ∃ S ∈ K, ∃ u ∈ T, subtreeAt T u ⊆ S := by
  by_contra hno
  push Not at hno
  have key : ∀ K' : Set ZFSet.{u}, K'.Finite → K' ⊆ K → ∃ u ∈ T, ∀ S ∈ K', u ∉ S := by
    intro K' hfin
    induction K', hfin using Set.Finite.induction_on with
    | empty => exact fun _ ↦ ⟨∅, hT.2.2.1, fun S hS ↦ hS.elim⟩
    | @insert S K' _ _ ih =>
      intro hs
      obtain ⟨u, hu, hn⟩ := ih fun _ h ↦ hs (.inr h)
      have h := hno S (hs (.inl rfl)) u hu
      obtain ⟨v, hv, hvS⟩ : ∃ v ∈ subtreeAt T u, v ∉ S := by
        by_contra h'
        push Not at h'
        exact h h'
      obtain ⟨hv, hc | hc⟩ := ZFSet.mem_sep.mp hv
      · refine ⟨u, hu, fun S' hS' h' ↦ ?_⟩
        rcases hS' with rfl | hS'
        · exact hvS (hpre _ (hs (.inl rfl)) u h' v (hT.2.1 hv) hc)
        · exact hn S' hS' h'
      · refine ⟨v, hv, fun S' hS' h' ↦ ?_⟩
        rcases hS' with rfl | hS'
        · exact hvS h'
        · exact hn S' hS' (hpre _ (hs (.inr hS')) v h' u (hT.2.1 hu) hc)
  obtain ⟨u, hu, hn⟩ := key K hK subset_rfl
  obtain ⟨S, hS, h⟩ := hc u hu
  exact hn S hS h

/-- The part of a thin tree around one of its nodes is thin. -/
theorem IsThin.subtree {t : ZFSet.{u}} (h : IsThin V I R T) (ht : t ∈ T) :
    IsThin V I R (subtreeAt T t) := by
  refine ⟨h.1.subtree ht, fun i hi v hv ↦ ?_⟩
  obtain ⟨hvT, hvt | htv⟩ := ZFSet.mem_sep.mp hv
  · obtain ⟨s, hs, hts, hn⟩ := h.2 i hi t ht
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, .inr hts⟩, fun _ h ↦ hts (hvt h), hn⟩
  · obtain ⟨s, hs, hts, hn⟩ := h.2 i hi v hvT
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, .inr fun _ h ↦ hts (htv h)⟩, hts, hn⟩

/-- **Fusion.** Below any member of the pool there is a thin tree `q` such that, for each `n`, at
most `2 ^ n` members of the pool satisfying the `n`-th requirement are predense below `q`. -/
theorem exists_fusion (hE : Pool V I R E D) (hI : I ∈ V) (hR : R ∈ V)
    (hc : PointCountable V I R) (hr : r ∈ E) :
    ∃ q, IsThin V I R q ∧ q ⊆ r ∧ ∃ A ∈ V, A ⊆ D ∧ ∀ n : ℕ,
      Set.encard {a | ZFSet.pair (zfNat n) a ∈ A} ≤ 2 ^ n ∧
      ∀ p, IsThin V I R p → p ⊆ q → ∃ a, ZFSet.pair (zfNat n) a ∈ A ∧
        ∃ p', IsThin V I R p' ∧ p' ⊆ p ∧ p' ⊆ a := by
  obtain ⟨L, f, H⟩ := exists_levels hE hI hR hc hr
  let B := powersetIn V rndBinSeqs.{u}
  let C := powersetIn V (ZFSet.prod ZFSet.omega.{u} (zfNat 2))
  have hbV : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have hB : B ∈ V := powersetIn_mem hbV
  have hC : C ∈ V := powersetIn_mem (prod_mem omega_mem (trans omega_mem (zfNat_mem_omega 2)))
  have hEV := hE.mem
  have hf := H.mem
  have hLV (n : ℕ) : L n ∈ V := by
    have h := trans hf (H.entry n)
    have h₁ : ZFSet.pair (L n) ∅ ∈ V := trans (trans h (ZFSet.mem_pair.mpr (.inr rfl)))
      (ZFSet.mem_pair.mpr (.inr rfl))
    exact trans (trans h₁ (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
  have huniq {n : ℕ} {c : ZFSet.{u}} (h : ZFSet.pair (zfNat n) (ZFSet.pair c ∅) ∈ f) : c = L n :=
    (ZFSet.pair_inj.mp (H.isFunc.2 _ _ _ h (H.entry n))).1
  have hparts {n T y a} (h : tri T y a ∈ L n) : T ∈ B ∧ y ∈ C ∧ a ∈ E := by
    obtain ⟨T', hT, y', hy, a', ha, he⟩ := H.code n _ h
    obtain ⟨rfl, h⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact ⟨hT, hy, ha⟩
  let q := ZFSet.sep (fun u ↦ ∀ n ∈ ZFSet.omega.{u}, ∀ c ∈ V, ZFSet.pair n (ZFSet.pair c ∅) ∈ f →
    ∃ T ∈ B, ∃ y ∈ C, ∃ a ∈ E, tri T y a ∈ c ∧ u ∈ T) rndBinSeqs.{u}
  let A := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ c ∈ V, ZFSet.pair n (ZFSet.pair c ∅) ∈ f ∧
    ∃ T ∈ B, ∃ y ∈ C, ∃ a ∈ E, tri T y a ∈ c ∧ z = ZFSet.pair n a) D
  have hq (u) : u ∈ q ↔ u ∈ rndBinSeqs.{u} ∧ ∀ n : ℕ, ∃ T y a, tri T y a ∈ L n ∧ u ∈ T := by
    refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ ⟨fun h n ↦ ?_, fun h n hn c _ hnc ↦ ?_⟩)
    · obtain ⟨T, -, y, -, a, -, h⟩ := h _ (zfNat_mem_omega n) _ (hLV n) (H.entry n)
      exact ⟨T, y, a, h⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain rfl := huniq hnc
      obtain ⟨T, y, a, h, hu⟩ := h n
      obtain ⟨h₁, h₂, h₃⟩ := hparts h
      exact ⟨T, h₁, y, h₂, a, h₃, h, hu⟩
  have hA (n : ℕ) (a) : ZFSet.pair (zfNat n) a ∈ A ↔ ∃ T y, tri T y a ∈ L n := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, m, _, c, _, hnc, T, _, y, _, a', _, h, he⟩ ↦ ?_,
      fun ⟨T, y, h⟩ ↦ ⟨(H.level n _ _ _ h).2.1, _, zfNat_mem_omega n, _, hLV n, H.entry n, T,
        (hparts h).1, y, (hparts h).2.1, a, (hparts h).2.2, h, rfl⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨T, y, huniq hnc ▸ h⟩
  have hqV : q ∈ V := sep_mem_of_definable (by zfdef) hbV
  have hDV := hE.req_mem
  have hAV : A ∈ V := sep_mem_of_definable (by zfdef) hE.req_mem
  have hup (n m : ℕ) {T y a} (h : tri T y a ∈ L n) : ∃ T' a', tri T' y a' ∈ L (n + m) := by
    induction m with
    | zero => exact ⟨T, a, h⟩
    | succ m ih =>
      obtain ⟨T', a', h'⟩ := ih
      obtain ⟨T'', a'', -, h''⟩ := H.keep _ _ _ _ h'
      exact ⟨T'', a'', h''⟩
  have hdown (n m : ℕ) : ∀ {T y a}, tri T y a ∈ L (n + m) → ∃ T' y' a', T ⊆ T' ∧
      tri T' y' a' ∈ L n := by
    induction m with
    | zero => exact fun h ↦ ⟨_, _, _, fun _ h ↦ h, h⟩
    | succ m ih =>
      intro T y a h
      obtain ⟨T₁, y₁, a₁, hs, h₁⟩ := H.back _ _ _ _ h
      obtain ⟨T₂, y₂, a₂, hs', h₂⟩ := ih h₁
      exact ⟨T₂, y₂, a₂, fun _ h ↦ hs' (hs h), h₂⟩
  have hbranch {n T y a} (h : tri T y a ∈ L n) {t} (ht : t ∈ rndBinSeqs.{u}) (hty : t ⊆ y) :
      t ∈ q := by
    refine (hq t).mpr ⟨ht, fun m ↦ ?_⟩
    obtain ⟨T₁, a₁, h₁⟩ := hup n m h
    rw [add_comm] at h₁
    obtain ⟨T₂, y₂, a₂, hs, h₂⟩ := hdown m n h₁
    exact ⟨T₂, y₂, a₂, h₂, hs ((H.level _ _ _ _ h₁).1.branch t ht hty)⟩
  have hpre (v) (hv : v ∈ q) (w) (hw : w ∈ rndBinSeqs.{u}) (hwv : w ⊆ v) : w ∈ q := by
    refine (hq w).mpr ⟨hw, fun n ↦ ?_⟩
    obtain ⟨T, y, a, h, hvT⟩ := ((hq v).mp hv).2 n
    exact ⟨T, y, a, h, (H.level _ _ _ _ h).1.pre v hvT w hw hwv⟩
  have hsub : q ⊆ rndBinSeqs.{u} := ZFSet.sep_subset
  have hnear (u) (hu : u ∈ q) : ∃ n T y a, tri T y a ∈ L n ∧ u ⊆ y ∧
      ∃ T' y' a', tri T' y' a' ∈ L (n + 1) ∧ u ⊆ y' ∧ y' ≠ y ∧
        ∀ i ∈ I, RowBranch R i y → ¬RowBranch R i y' := by
    have huB := hsub hu
    obtain ⟨n, hn, -⟩ := exists_isFunc_of_mem_rndBinSeqs huB
    obtain ⟨T, y, a, h, huT⟩ := ((hq u).mp hu).2 n
    obtain ⟨hray, -, -, t, ht, hty, hd, hct⟩ := H.level _ _ _ _ h
    have hut : u ⊆ t := subset_of_comparable huB ht (hct u huT) (hn ▸ hd)
    refine ⟨n, T, y, a, h, fun _ h ↦ hty (hut h), ?_⟩
    obtain ⟨T', y', a', hs, hne, hav, h'⟩ := H.leave _ _ _ _ h
    refine ⟨T', y', a', h', ?_, hne, hav⟩
    have hray' := (H.level _ _ _ _ h').1
    obtain ⟨m, hm, -⟩ := exists_isFunc_of_mem_rndBinSeqs ht
    obtain ⟨s, hs', hsy, hsd⟩ := exists_node hray'.point m
    exact fun _ h ↦ hsy (subset_of_comparable ht hs'
      (hct s (hs (hray'.branch s hs' hsy))).symm (hm ▸ hsd ▸ fun _ h ↦ h) (hut h))
  have hext {n T y a} (h : tri T y a ∈ L n) {u s} (hu : u ∈ rndBinSeqs.{u})
      (hs : s ∈ rndBinSeqs.{u}) (huy : u ⊆ y) (hsy : s ⊆ y) : ∃ v ∈ q, u ⊆ v ∧ s ⊆ v ∧ v ⊆ y := by
    have hyf := isFunction_of_isFunc (H.level _ _ _ _ h).1.point
    rcases node_comparable hyf hu hs huy hsy with h' | h'
    · exact ⟨s, hbranch h hs hsy, h', fun _ h ↦ h, hsy⟩
    · exact ⟨u, hbranch h hu huy, fun _ h ↦ h, h', huy⟩
  have hthin : IsThin V I R q := by
    refine ⟨⟨hqV, hsub, ?_, fun v hv w hw h ↦
      hpre v hv w (prefix_mem_rndBinSeqs (hsub hv) hw h) h, fun u hu ↦ ?_⟩, fun i hi u hu ↦ ?_⟩
    · obtain ⟨T, y, a, h⟩ := H.init
      exact hbranch h empty_mem_rndBinSeqs (ZFSet.empty_subset _)
    · obtain ⟨n, T, y, a, h, huy, T', y', a', h', huy', hne, -⟩ := hnear u hu
      have hp := (H.level _ _ _ _ h).1.point
      have hp' := (H.level _ _ _ _ h').1.point
      obtain ⟨s, hs, hsy, hn⟩ : ∃ s ∈ rndBinSeqs.{u}, s ⊆ y ∧ ¬s ⊆ y' := by
        by_contra hno
        push Not at hno
        exact hne (point_eq hp hp' hno).symm
      obtain ⟨s', hs', hsy', hd⟩ := exists_node hp' (exists_isFunc_of_mem_rndBinSeqs hs).choose
      obtain ⟨v, hv, huv, hsv, hvy⟩ := hext h (hsub hu) hs huy hsy
      obtain ⟨v', hv', huv', hsv', hvy'⟩ := hext h' (hsub hu) hs' huy' hsy'
      refine split_of_incomparable hpre hsub (hsub hu) hv hv' huv huv'
        (fun h ↦ hn fun _ h' ↦ hvy' (h (hsv h'))) fun hvv ↦ hn ?_
      have h₁ : s' ⊆ y := fun _ h ↦ hvy (hvv (hsv' h))
      have h₂ := node_subset (isFunction_of_isFunc hp) hs hsy h₁
        ((exists_isFunc_of_mem_rndBinSeqs hs).choose_spec.1 ▸ hd ▸ fun _ h ↦ h)
      exact fun _ h ↦ hsy' (h₂ h)
    · obtain ⟨n, T, y, a, h, huy, T', y', a', h', huy', hne, hav⟩ := hnear u hu
      have key {n T y a} (h : tri T y a ∈ L n) (huy : u ⊆ y) (hb : ¬RowBranch R i y) :
          ∃ s ∈ q, u ⊆ s ∧ ZFSet.pair i s ∉ R := by
        unfold RowBranch at hb
        push Not at hb
        obtain ⟨t, ht, hty, hn⟩ := hb
        obtain ⟨v, hv, huv, htv, -⟩ := hext h (hsub hu) ht huy hty
        exact ⟨v, hv, huv, fun h ↦ hn (hc.1 i hi v (hsub hv) t ht htv h)⟩
      by_cases hb : RowBranch R i y
      · exact key h' huy' (hav i hi hb)
      · exact key h huy hb
  refine ⟨q, hthin, ?_, A, hAV, ZFSet.sep_subset, fun n ↦ ⟨?_, fun p hp hpq ↦ ?_⟩⟩
  · intro u hu
    obtain ⟨T, y, a, h, hu⟩ := ((hq u).mp hu).2 0
    exact H.bound T y a h hu
  · have hs : {a | ZFSet.pair (zfNat n) a ∈ A} ⊆
        (fun x ↦ Classical.epsilon fun a ↦ ∃ T y, x = tri T y a) '' {x | x ∈ L n} := by
      intro a ha
      obtain ⟨T, y, h⟩ := (hA n a).mp ha
      obtain ⟨T', y', he⟩ := Classical.epsilon_spec
        (p := fun b ↦ ∃ T' y', tri T y a = tri T' y' b) ⟨a, T, y, rfl⟩
      exact ⟨_, h, (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).2).2.symm⟩
    exact (Set.encard_le_encard hs).trans ((Set.encard_image_le _ _).trans (H.card n))
  · have hfin : {T | ∃ y a, tri T y a ∈ L n}.Finite := by
      have hL : {x | x ∈ L n}.Finite := Set.finite_of_encard_le_coe (k := 2 ^ n)
        (by exact_mod_cast H.card n)
      refine (hL.image fun x ↦ Classical.epsilon fun T ↦ ∃ y a, x = tri T y a).subset ?_
      rintro T ⟨y, a, h⟩
      obtain ⟨y', a', he⟩ := Classical.epsilon_spec
        (p := fun S ↦ ∃ y' a', tri T y a = tri S y' a') ⟨T, y, a, rfl⟩
      exact ⟨_, h, (ZFSet.pair_inj.mp he).1.symm⟩
    obtain ⟨T, ⟨y, a, h⟩, u, hu, hs⟩ := exists_cone hp.1 hfin
      (fun T ⟨y, a, h⟩ ↦ (H.level _ _ _ _ h).1.pre) fun u hu ↦ by
        obtain ⟨T, y, a, h, huT⟩ := ((hq u).mp (hpq hu)).2 n
        exact ⟨T, ⟨y, a, h⟩, huT⟩
    exact ⟨a, (hA n a).mpr ⟨T, y, h⟩, _, hp.subtree hu, ZFSet.sep_subset,
      fun _ h' ↦ (H.level _ _ _ _ h).2.2.1 (hs h')⟩

end TopologyByExample.Forcing.PartitionForcing
