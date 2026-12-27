/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Layers.Leaves
public import TopologyByExample.Spaces.CubeBeta.Layers.Core

/-!
# Regular neighbourhoods in the two layered spaces

We obtain regular open sets by controlling omitted joints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CubeBeta.Layers

/-! ## Recovery of the basic sets from small assignments

A neighbourhood of a full point contains its restrictions to arbitrarily
large countable domains. A neighbourhood at the top contains the full
copies at all high levels. These two observations reduce recovery from
the joints to conditions on the individual basic sets.
-/

section

open Set Filter Topology Function

variable {Y : Type} [TopologicalSpace Y] {R U V : Set Y}

theorem Recovered.inter (h : Recovered R U) (k : Recovered R V) : Recovered R (U ∩ V) :=
  fun W ho hs ↦ subset_inter (h W ho (hs.trans inter_subset_left))
    (k W ho (hs.trans inter_subset_right))

theorem Recovered.shrink (h : Recovered R V) (hs : U ⊆ V)
    (hh : ∀ y ∈ V, y ∉ R → y ∈ U) : Recovered R U := by
  intro W ho hw y hy
  by_cases hr : y ∈ R
  · exact hw ⟨hy, hr⟩
  exact hh y (h W ho (hw.trans hs) hy) hr

namespace Core

open Piece

variable {P : Setup}

theorem recover {U : Set (Core P)}
    (hrow : ∀ n t, (∀ Q : Set P.B, Q.Countable →
      ∃ D : P.d.family, Q ⊆ D.val ∧ node n (cut t D) ∈ U) → node n (full t) ∈ U)
    (htip : ∀ t, (∀ᶠ n in atTop, node n (full t) ∈ U) → tip t ∈ U) :
    Recovered (joints P) U := by
  intro V ho h
  have hn (n : ℤ) (t : P.T) (ht : node n (full t) ∈ V) : node n (full t) ∈ U := by
    obtain ⟨F, _, hk⟩ := (rules ho).hor n _ ht
    refine hrow n t fun Q hQ ↦ ?_
    obtain ⟨D, hd, hs⟩ := P.d.extend _ (hQ.union F.countable_toSet)
    exact ⟨⟨D, hd⟩, subset_union_left.trans hs,
      h ⟨hk _ (cut_le t ⟨D, hd⟩) (subset_union_right.trans hs), hd⟩⟩
  rintro (⟨n, p⟩ | t) hx
  · rcases p.forms with ⟨t, D, rfl⟩ | ⟨t, rfl⟩
    · exact h ⟨hx, cut_joint ..⟩
    exact hn _ _ hx
  exact htip t (((copies_tendsto t).eventually (ho.mem_nhds hx)).mono fun m hm ↦ hn m t hm)

theorem cyl_recover (p : Piece P) (F : Finset P.B) : Recovered (joints P) (cyl p F) := by
  refine recover (fun m t h ↦ ?_) fun _ h ↦ h.exists.choose_spec
  obtain ⟨D, _, hd⟩ := h ∅ countable_empty
  exact Match.up hd (cut_le t D)

theorem above_recover (n : ℤ) : Recovered (joints P) {x | Above n x} := by
  refine recover (fun m t h ↦ ?_) fun _ _ ↦ trivial
  obtain ⟨_, _, hd⟩ := h ∅ countable_empty
  exact hd

theorem cone_recover (n : ℤ) (p : Piece P) : Recovered (joints P) (cone n p) := by
  refine recover (fun m t h ↦ ?_) fun t h ↦ ?_
  · by_cases hm : m = n
    · subst m
      apply in_cone
      by_contra hn
      obtain ⟨F, _, hk⟩ := test_not_le hn
      obtain ⟨D, hd, hh⟩ := h _ F.countable_toSet
      exact hk _ (match_of_le (cut_le t D) hd) (level_cone.mp hh)
    obtain ⟨D, _, hh⟩ := h ∅ countable_empty
    obtain ⟨ha, hc⟩ := hh.resolve_left (by rintro ⟨_, _, he⟩; exact hm (node.inj he).1)
    exact .inr ⟨ha, fun hs ↦ (hc hs).mono (cut_le t D)⟩
  obtain ⟨m, hm, hh⟩ := ((eventually_gt_atTop n).and h).exists
  exact .inr ⟨trivial, (above_cone hh hm).2⟩

end Core

end

/-! ## Regular open sets in the crossing construction

A top neighbourhood uses one test at each integer level to control the
restrictions compatible with the centre. These level-dependent
conditions are open, and they never exclude full points.
-/

section

open Set Filter Topology Function

namespace Core

open Piece

variable {P : Setup} {t : P.T}

/-- Level-dependent tests on compatible partial assignments. -/
def guards (t : P.T) (φ : ℤ → Finset P.B) : Set (Core P) :=
  {y | match y with
    | tip _ => True
    | node n p => Admit p t (φ n)}

private theorem guard_test (hs : P.style = .cross) {n : ℤ} {p : Piece P}
    {φ : ℤ → Finset P.B} (h : node n p ∈ guards t φ) :
    ∃ F : Finset P.B, (F : Set P.B) ⊆ p.dom ∧
      ∀ y : Core P, AtRow n p y → y.piece.Match p F → y ∈ guards t φ := by
  by_cases hc : p.Clash (full t)
  · obtain ⟨F, hf, hh⟩ := hc.test
    refine ⟨F, hf, ?_⟩
    rintro (⟨m, q⟩ | u) _ hm
    · exact admit_cross hs _ (hh _ hm)
    trivial
  have hf : (φ n : Set P.B) ⊆ p.dom := by
    rcases (show Admit p t (φ n) from h) with hd | ⟨_, he⟩
    · rw [hd]
      exact subset_univ _
    exact he.resolve_left hc
  refine ⟨φ n, hf, fun y hy hm ↦ ?_⟩
  rcases hy with ⟨q, _, rfl⟩ | ⟨_, _, hy⟩
  · exact Or.inr ⟨hs, Or.inr hm.left⟩
  cases y with
  | tip _ => trivial
  | node m q => exact admit_cross hs _ (hy.symm.mono (compatible_full.mp hc)).symm

theorem guards_open (hs : P.style = .cross) (t : P.T) (φ : ℤ → Finset P.B) :
    IsOpen (guards t φ) := by
  refine ⟨?_, ?_, fun _ _ _ _ _ _ ↦ trivial, ?_⟩
  · intro n p hp
    obtain ⟨F, hf, hk⟩ := guard_test hs hp
    exact ⟨F, hf, fun q hq h' ↦ hk _ (.inl ⟨q, hq, rfl⟩) (match_of_le hq h')⟩
  · intro _ n p hp
    obtain ⟨F, hf, hk⟩ := guard_test hs hp
    exact ⟨F, hf, fun y hy hm hc ↦ hk _ (.inr ⟨hs, hy, hc⟩) hm⟩
  intro u _
  by_cases hu : (full u).Clash (full t)
  · obtain ⟨F, _, hk⟩ := hu.test
    exact ⟨F, 0, φ, fun _ _ ↦ trivial, fun _ _ _ hm _ ↦ admit_cross hs _ (hk _ hm)⟩
  have he := full_injective (full_maximal (compatible_full.mp hu))
  subst u
  exact ⟨∅, 0, φ, fun _ _ ↦ trivial, fun _ _ _ _ ha ↦ ha⟩

theorem guards_recover (t : P.T) (φ : ℤ → Finset P.B) :
    Recovered (joints P) (guards t φ) :=
  recover (fun _ _ _ ↦ admit_full ..) (fun _ _ ↦ trivial)

theorem cross_basis (hs : P.style = .cross) : RecoveryBasis (joints P) := by
  rintro (⟨n, p⟩ | t) U hu hx
  · obtain ⟨F, hf, hk⟩ := row_test hu hx
    exact ⟨cone n p ∩ cyl p F, fun _ h ↦ hk _ (atRow_of_cone hs h.1) h.2,
      (cone_open n p).inter (cyl_open p F), ⟨self_cone .., match_self hf⟩,
      (cone_recover _ _).inter (cyl_recover _ _)⟩
  obtain ⟨F, k, φ, ht, hn⟩ := (rules hu).top t hx
  refine ⟨_, ?_, ((above_open (k - 1)).inter (guards_open hs t φ)).inter (cyl_open (full t) F),
    ⟨⟨trivial, trivial⟩, match_full t F⟩,
    ((above_recover _).inter (guards_recover _ _)).inter (cyl_recover _ _)⟩
  rintro (⟨m, q⟩ | u) ⟨⟨ha, hg⟩, hm⟩
  · have : k - 1 < m := ha
    exact hn m (by omega) q hm hg
  exact ht u hm

end Core

end

/-! ## Regular open sets in the compact fibre construction

An open set around a level point can be shrunk to one horizontal cone
and a uniform upper tail. Intersect with the original open set to keep
exactly the required small assignments. All retained full points and
top points already lie in the original open set.
-/

section

open Set Filter Topology Function

namespace Core

open Piece

variable {P : Setup}

/-- A set which contains all the top points and prescribes the integer rows. -/
def rows (f : ℤ → Piece P → Prop) : Set (Core P) :=
  {y | match y with
    | tip _ => True
    | node n p => f n p}

theorem rows_open (hs : P.style = .fiber) (f : ℤ → Piece P → Prop) (k : ℤ)
    (hh : ∀ n p, f n p → ∃ F : Finset P.B, (F : Set P.B) ⊆ p.dom ∧
      ∀ q ≤ p, (F : Set P.B) ⊆ q.dom → f n q)
    (hu : ∀ m ≥ k, ∀ t, f m (full t)) : IsOpen (rows f) := by
  refine ⟨hh, fun h ↦ (by cases hs.symm.trans h), fun _ _ _ _ _ _ ↦ trivial, ?_⟩
  exact tip_rule_of_tails hs fun _ _ ↦ ⟨∅, k, fun u _ ↦ ⟨trivial, fun m hm ↦ hu m hm u⟩⟩

/-- Keep one row and all levels above a threshold. -/
def trim (P : Setup) (n k : ℤ) : Set (Core P) := rows fun m _ ↦ m = n ∨ k ≤ m

theorem trim_open (hs : P.style = .fiber) (n k : ℤ) : IsOpen (trim P n k) :=
  rows_open hs _ k (fun _ _ h ↦ ⟨∅, by simp, fun _ _ _ ↦ h⟩) (fun _ h _ ↦ .inr h)

theorem trim_recover (n k : ℤ) : Recovered (joints P) (trim P n k) := by
  refine recover (fun _ _ h ↦ ?_) fun _ _ ↦ trivial
  obtain ⟨_, _, hh⟩ := h ∅ countable_empty
  exact hh

theorem fiber_basis (hs : P.style = .fiber) : RecoveryBasis (joints P) := by
  rintro (⟨n, p⟩ | t) U hu hx
  · obtain ⟨F, k, hF, hk⟩ := fibre_tail hs hu hx
    let V := cone n p ∩ trim P n k ∩ cyl p F
    have ho : IsOpen V := ((cone_open ..).inter (trim_open hs ..)).inter (cyl_open ..)
    have hr : Recovered (joints P) V :=
      ((cone_recover _ _).inter (trim_recover _ _)).inter (cyl_recover _ _)
    refine ⟨V ∩ U, inter_subset_right, ho.inter hu, ⟨⟨⟨self_cone .., Or.inl rfl⟩,
      match_self hF⟩, hx⟩, hr.shrink inter_subset_left ?_⟩
    rintro y hy hj
    refine ⟨hy, ?_⟩
    cases y with
    | tip t => exact (hk _ hy.2).1
    | node m q =>
      rcases q.forms with ⟨t, D, rfl⟩ | ⟨t, rfl⟩
      · exact (hj (cut_joint ..)).elim
      rcases hy.1.2 with rfl | hm
      · exact (show p = full t from full_maximal (level_cone.mp hy.1.1)) ▸ hx
      exact (hk t hy.2).2 m hm
  obtain ⟨F, k, hk⟩ := tip_tail hu hx
  let V := {x : Core P | Above (k - 1) x} ∩ cyl (full t) F
  have hr : Recovered (joints P) V := (above_recover _).inter (cyl_recover _ _)
  refine ⟨V ∩ U, inter_subset_right, ((above_open _).inter (cyl_open ..)).inter hu,
    ⟨⟨trivial, match_full t F⟩, hx⟩, hr.shrink inter_subset_left ?_⟩
  rintro y hy hj
  refine ⟨hy, ?_⟩
  cases y with
  | tip t => exact (hk _ hy.2).1
  | node m q =>
    rcases q.forms with ⟨u, D, rfl⟩ | ⟨u, rfl⟩
    · exact (hj (cut_joint ..)).elim
    have : k - 1 < m := hy.1
    exact (hk _ hy.2).2 m (by omega)

end Core

end

end TopologyByExample.CubeBeta.Layers
