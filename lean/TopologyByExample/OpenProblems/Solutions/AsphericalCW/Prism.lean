/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Homotopy.Contractible
public import TopologyByExample.OpenProblems.Solutions.AsphericalCW.Cochain
import Mathlib.Tactic.Abel

/-!
# Local primitives on a contractible space

The prism formula compares the pullbacks by two maps. An interval subdivision lets us use
this formula along a contraction on neighborhoods of a compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open Filter Set Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

private def prism {E V : Type*} [AddCommGroup V] (u v : E → E)
    (f : List E → V) (l : List E) : V :=
  match l with
  | [] => 0
  | x :: xs => f (u x :: v x :: xs.map v) - prism u v (fun l ↦ f (u x :: l)) xs
termination_by structural l

variable {E V : Type*} [AddCommGroup V]

private theorem cob_sub (f g : List E → V) (l : List E) :
    cob (f - g) l = cob f l - cob g l := cob_sub_apply f g l

private theorem prism_sub (u v : E → E) (f g : List E → V) (l : List E) :
    prism u v (f - g) l = prism u v f l - prism u v g l := by
  induction l generalizing f g with
  | nil => simp [prism]
  | cons x xs ih =>
    simp only [prism]
    change f _ - g _ - prism u v ((fun l ↦ f (u x :: l)) - fun l ↦ g (u x :: l)) xs = _
    rw [ih]
    abel

private theorem cob_prism_add_prism_cob (u v : E → E) (f : List E → V) (l : List E) :
    cob (prism u v f) l + prism u v (cob f) l = f (l.map v) - f (l.map u) := by
  induction l generalizing f with
  | nil => simp [prism]
  | cons x xs ih =>
    let fx : List E → V := fun l ↦ f (u x :: l)
    let fxy : List E → V := fun l ↦ f (u x :: v x :: l)
    have hc : cob (prism u v f) (x :: xs) =
        prism u v f xs - cob fxy (xs.map v) + cob (prism u v fx) xs := by
      rw [cob_cons]
      change prism u v f xs - cob ((fun l ↦ fxy (l.map v)) - prism u v fx) xs = _
      rw [cob_sub, ← cob_map]
      abel
    have hp : prism u v (cob f) (x :: xs) =
        f ((x :: xs).map v) - fx (xs.map v) + cob fxy (xs.map v) -
          prism u v f xs + prism u v (cob fx) xs := by
      rw [prism]
      change cob f (u x :: v x :: xs.map v) - prism u v (f - cob fx) xs = _
      rw [prism_sub, cob_cons, cob_cons]
      change f ((x :: xs).map v) - (fx (xs.map v) - cob fxy (xs.map v)) -
        (prism u v f xs - prism u v (cob fx) xs) = _
      abel
    rw [hc, hp]
    calc
      _ = f ((x :: xs).map v) - fx (xs.map v) +
          (cob (prism u v fx) xs + prism u v (cob fx) xs) := by abel
      _ = _ := by
        rw [ih]
        change f ((x :: xs).map v) - fx (xs.map v) + (fx (xs.map v) - fx (xs.map u)) =
          f ((x :: xs).map v) - fx (xs.map u)
        abel

private theorem prism_zero_of_mapsTo (u v : E → E) (f : List E → V) (l : List E)
    {U W : Set E} (hu : MapsTo u U W) (hv : MapsTo v U W)
    (hzero : ∀ l : List E, (∀ z ∈ l, z ∈ W) → f l = 0)
    (hl : ∀ z ∈ l, z ∈ U) : prism u v f l = 0 := by
  induction l generalizing f with
  | nil => rfl
  | cons x xs ih =>
    have hx : x ∈ U := hl _ (List.mem_cons_self ..)
    have hxs : ∀ z ∈ xs, z ∈ U := fun z hz ↦ hl z (List.mem_cons_of_mem _ hz)
    rw [prism, hzero, ih, sub_zero]
    · intro ys hys
      exact hzero _ (by simpa [hu hx] using hys)
    · exact hxs
    · intro z hz
      simp only [List.mem_cons, List.mem_map] at hz
      rcases hz with rfl | rfl | ⟨y, hy, rfl⟩
      · exact hu hx
      · exact hv hx
      · exact hv (hxs y hy)

private theorem near_add_local [TopologicalSpace E] {K : Set E} {f g : List E → V}
    (hf : Near K f) (hg : Near K g) : Near K (f + g) := by
  intro x hx
  obtain ⟨U, hU, hf'⟩ := hf x hx
  obtain ⟨W, hW, hg'⟩ := hg x hx
  refine ⟨U ∩ W, inter_mem hU hW, fun l hl ↦ ?_⟩
  change f l + g l = 0
  rw [hf' l (fun z hz ↦ (hl z hz).1), hg' l (fun z hz ↦ (hl z hz).2), add_zero]

private theorem exists_prism_subdivision [TopologicalSpace E] (K : Set E) (hK : IsCompact K)
    (H : C(I × E, E)) (f : List E → V) (hf : Near (H '' (univ ×ˢ K)) f) :
    ∃ t : ℕ → I, t 0 = 0 ∧ (∃ m, t m = 1) ∧
      ∀ n, Near K (prism (fun x ↦ H (t (n + 1), x)) (fun x ↦ H (t n, x)) f) := by
  classical
  let Good (S : Set I) : Prop := ∀ x ∈ K, ∃ U ∈ 𝓝 x, ∃ W : Set E,
    MapsTo H (S ×ˢ U) W ∧ ∀ l : List E, (∀ z ∈ l, z ∈ W) → f l = 0
  let c : {S : Set I // IsOpen S ∧ Good S} → Set I := Subtype.val
  have hcover : univ ⊆ ⋃ i, c i := by
    intro t _
    have hrect (x : K) : ∃ A : Set I, ∃ B W : Set E,
        IsOpen A ∧ IsOpen B ∧ t ∈ A ∧ x.val ∈ B ∧ MapsTo H (A ×ˢ B) W ∧
          ∀ l : List E, (∀ z ∈ l, z ∈ W) → f l = 0 := by
      have hx : H (t, x.val) ∈ H '' (univ ×ˢ K) :=
        ⟨(t, x.val), ⟨mem_univ _, x.property⟩, rfl⟩
      obtain ⟨W, hW, hzero⟩ := hf _ hx
      have hpre : IsOpen (H ⁻¹' interior W) := isOpen_interior.preimage H.continuous
      have hmem : (t, x.val) ∈ H ⁻¹' interior W := mem_interior_iff_mem_nhds.mpr hW
      obtain ⟨A, B, hA, hB, ht, hxB, hsub⟩ := isOpen_prod_iff.mp hpre t x.val hmem
      exact ⟨A, B, W, hA, hB, ht, hxB, fun _ hp ↦ interior_subset (hsub hp), hzero⟩
    choose A B W hA hB ht hxB hmaps hzero using hrect
    obtain ⟨s, hs⟩ := hK.elim_finite_subcover B hB
      (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hxB ⟨x, hx⟩⟩)
    let S : Set I := ⋂ i ∈ s, A i
    have hS : IsOpen S := isOpen_biInter_finset fun i _ ↦ hA i
    have hSt : t ∈ S := mem_iInter₂.mpr fun i _ ↦ ht i
    have hgood : Good S := by
      intro x hx
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hs hx)
      obtain ⟨his, hxi⟩ := mem_iUnion.mp hi
      refine ⟨B i, (hB i).mem_nhds hxi, W i, ?_, hzero i⟩
      intro p hp
      exact hmaps i ⟨mem_iInter₂.mp hp.1 i his, hp.2⟩
    exact mem_iUnion.mpr ⟨⟨S, hS, hgood⟩, hSt⟩
  obtain ⟨t, ht, hmono, ⟨m, hm⟩, hsub⟩ :=
    exists_monotone_Icc_subset_open_cover_unitInterval (c := c) (fun i ↦ i.property.1) hcover
  refine ⟨t, ht, ⟨m, hm m le_rfl⟩, fun n x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := hsub n
  obtain ⟨U, hU, W, hmaps, hzero⟩ := i.property.2 x hx
  have hle : t n ≤ t (n + 1) := hmono (Nat.le_succ _)
  exact ⟨U, hU, fun l hl ↦ prism_zero_of_mapsTo _ _ f l
    (fun y hy ↦ hmaps ⟨hi ⟨hle, le_rfl⟩, hy⟩)
    (fun y hy ↦ hmaps ⟨hi ⟨le_rfl, hle⟩, hy⟩) hzero hl⟩

/-- Near a compact subset of a contractible space, a cochain whose coboundary vanishes near
the compact trace of a contraction admits a local primitive. -/
public theorem compact_primitive [TopologicalSpace E] [ContractibleSpace E]
    (K : Set E) (hK : IsCompact K) :
    ∃ L : Set E, IsCompact L ∧ ∀ f : List E → V, Near L (cob f) →
      ∃ g : List E → V, Near K (f - cob g) := by
  obtain ⟨base, ⟨H⟩⟩ := id_nullhomotopic E
  let trace : Set E := H '' (univ ×ˢ K)
  refine ⟨insert base trace, ((isCompact_univ.prod hK).image H.continuous).insert base, ?_⟩
  intro f hf
  obtain ⟨t, ht₀, ⟨m, hm⟩, hprism⟩ :=
    exists_prism_subdivision K hK H.toContinuousMap (cob f)
      (fun x hx ↦ hf x (mem_insert_of_mem _ hx))
  let u (n : ℕ) (x : E) := H (t n, x)
  have hu₀ : u 0 = id := by
    funext x
    change H (t 0, x) = x
    rw [ht₀]
    exact H.apply_zero x
  have hum : u m = fun _ ↦ base := by
    funext x
    change H (t m, x) = base
    rw [hm]
    exact H.apply_one x
  have hprefix (n : ℕ) :
      ∃ g : List E → V, Near K (fun l ↦ f l - f (l.map (u n)) - cob g l) := by
    induction n with
    | zero =>
      refine ⟨0, fun x _ ↦ ⟨univ, univ_mem, fun l _ ↦ ?_⟩⟩
      have hz : cob (0 : List E → V) l = 0 := by
        simpa using (cob_sub f f l)
      simp [hu₀, hz]
    | succ n ih =>
      obtain ⟨g, hg⟩ := ih
      let p := prism (u (n + 1)) (u n) f
      refine ⟨g + p, ?_⟩
      have hs := near_add_local hg (hprism n)
      convert hs using 1
      funext l
      change f l - f (l.map (u (n + 1))) - cob (g + p) l =
        (f l - f (l.map (u n)) - cob g l) + prism (u (n + 1)) (u n) (cob f) l
      have hp : f (l.map (u n)) - f (l.map (u (n + 1))) - cob p l =
          prism (u (n + 1)) (u n) (cob f) l := by
        apply sub_eq_iff_eq_add.mpr
        exact (cob_prism_add_prism_cob (u (n + 1)) (u n) f l).symm.trans (add_comm _ _)
      rw [cob_add, ← hp]
      abel
  obtain ⟨g, hg⟩ := hprefix m
  let a (l : List E) := f (base :: l.map (u m))
  refine ⟨g + a, ?_⟩
  have ha (l : List E) : f (l.map (u m)) - cob a l = 0 := by
    obtain ⟨W, hW, hzero⟩ := hf base (mem_insert _ _)
    have hc := hzero (base :: l.map (u m)) (by
      intro z hz
      simp only [hum, List.mem_cons, List.mem_map] at hz
      rcases hz with rfl | ⟨y, hy, rfl⟩ <;> exact mem_of_mem_nhds hW)
    rwa [cob_cons, cob_map] at hc
  convert hg using 1
  funext l
  change f l - cob (g + a) l = f l - f (l.map (u m)) - cob g l
  have ha' := sub_eq_zero.mp (ha l)
  rw [cob_add, ha']
  abel

end TopologyByExample.AsphericalCW
