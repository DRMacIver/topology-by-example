/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import all TopologyByExample.OpenProblems.Solutions.OscillatingFanMarkers
public import TopologyByExample.Theorems.MarkerSpace
public import TopologyByExample.OpenProblems.Solutions.OscillatingFanRays

/-!
# Rigid thinnings of products with marked trees

Enumerate a countable basis. In each basic open set place an entire marker,
making their sizes strictly increasing. An open set disjoint from its image
under a homeomorphism would contain one of these invariant sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.MarkerTree

namespace TopologyByExample.OpenProblems.Solutions.OscillatingFan

noncomputable section

variable {X : Type} [TopologicalSpace X] {V : Type} [NormedAddCommGroup V]
    {D : Data V} (M : Marking D)

private theorem small_branch {U : Set D.carrier} (ho : IsOpen U) (hn : U.Nonempty) (N : ℕ) :
    ∃ i : Branch, N < M.m (node i) ∧ M.M (node i) ⊆ U := by
  obtain ⟨x, ⟨j, μ, p, hp, hx⟩, hu⟩ := M.dense_nonroot.exists_mem_open ho hn
  obtain ⟨ε, he, hs⟩ := Metric.isOpen_iff.mp ho x hu
  obtain ⟨k, hk, hm⟩ := M.exists_child_near hp (half_pos he)
    (lt_min (half_pos he) (by positivity : 0 < ((N : ℝ) + 1)⁻¹))
  rw [lt_min_iff] at hm
  refine ⟨(k, j :: μ), ?_, ?_⟩
  · have hp' : 0 < (M.m (k :: j :: μ) : ℝ) := by
      have := M.two_le k (j :: μ)
      exact_mod_cast (by omega : 0 < M.m (k :: j :: μ))
    have := (inv_lt_inv₀ hp' (by positivity)).mp hm.2
    exact_mod_cast (lt_trans (by linarith : (N : ℝ) < N + 1) this)
  · intro y hy
    apply hs
    rw [Metric.mem_ball]
    change dist y.val x.val < ε
    rw [hx]
    have h := M.dist_le_of_mem_M (k := k) (ν := j :: μ) hy
    apply lt_of_le_of_lt (dist_triangle _ (D.vec (j :: μ) (D.att (j :: μ) k)) _)
    rw [Data.dist_vec]
    exact (add_lt_add (h.trans_lt hm.1) hk).trans_eq (add_halves ε)

private theorem plain_dense : Dense (plain M) := by
  intro x
  apply mem_closure_iff.mpr
  intro U hu hx
  obtain ⟨i, -, hs⟩ := small_branch M hu ⟨x, hx⟩ 0
  exact ⟨_, hs (joint_mem M i), joint_plain M i⟩

private theorem marked_gdelta [MetrizableSpace X] (c : Branch → X) : IsGδ (marked M c) := by
  have he : marked M c = ⋂ i, {x : X × D.carrier | x.2 ∈ tips M i → x.1 = c i} := by
    ext; simp [marked]
  rw [he]
  apply IsGδ.iInter
  intro i
  have hf : IsClosed (tips M i) := (show (tips M i).Finite from (fin_marker M i).sdiff).isClosed
  have he' : {x : X × D.carrier | x.2 ∈ tips M i → x.1 = c i} =
      Prod.snd ⁻¹' (tips M i)ᶜ ∪ Prod.fst ⁻¹' {c i} := by ext; simp [imp_iff_not_or]
  rw [he']
  exact (hf.isOpen_compl.preimage continuous_snd).isGδ.union
    (isClosed_singleton.preimage continuous_fst).isGδ

private def Placed (c : Branch → X) : Prop :=
  ∀ U : Set (X × D.carrier), IsOpen U → U.Nonempty →
    ∃ i : Branch, ∀ w ∈ tips M i, (c i, w) ∈ U

private theorem placement [Nonempty X] [SecondCountableTopology X]
    [SecondCountableTopology D.carrier] : ∃ c : Branch → X, Placed M c := by
  obtain ⟨B, hb⟩ := exists_seq_basis (X × D.carrier)
  obtain ⟨x⟩ := ‹Nonempty X›
  have hs (n N : ℕ) : ∃ i : Branch, N < M.m (node i) ∧
      ∃ a : X, (B n).Nonempty → ∀ w ∈ tips M i, (a, w) ∈ B n := by
    by_cases hn : (B n).Nonempty
    · obtain ⟨⟨a, w⟩, hw⟩ := hn
      have ho : IsOpen ((fun v ↦ (a, v)) ⁻¹' B n) :=
        (hb.isOpen (mem_range_self n)).preimage (continuous_const.prodMk continuous_id)
      obtain ⟨i, hi, h⟩ := small_branch M ho ⟨w, hw⟩ N
      exact ⟨i, hi, a, fun _ _ hw ↦ h hw.1⟩
    · obtain ⟨i, hi, -⟩ := small_branch M isOpen_univ ⟨joint D (0, []), trivial⟩ N
      exact ⟨i, hi, x, fun h ↦ (hn h).elim⟩
  choose f hf g hg using hs
  let b : ℕ → Branch := Nat.rec (f 0 0) (fun n i ↦ f (n + 1) (M.m (node i)))
  have hmono : StrictMono (fun n ↦ M.m (node (b n))) :=
    strictMono_nat_of_lt_succ fun n ↦ hf (n + 1) _
  have hi : Injective b := fun _ _ h ↦ hmono.injective (congrArg (fun i ↦ M.m (node i)) h)
  have ha (n) : ∃ a : X, (B n).Nonempty → ∀ w ∈ tips M (b n), (a, w) ∈ B n := by
    cases n with
    | zero => exact ⟨g 0 0, hg 0 0⟩
    | succ n => exact ⟨g (n + 1) _, hg (n + 1) (M.m (node (b n)))⟩
  choose a ha using ha
  refine ⟨extend b a (fun _ ↦ x), ?_⟩
  rintro U hu ⟨y, hy⟩
  obtain ⟨_, ⟨n, rfl⟩, hn, hs⟩ := hb.exists_subset_of_mem_open hy hu
  refine ⟨b n, ?_⟩
  rw [hi.extend_apply]
  exact fun w hw ↦ hs (ha n ⟨y, hn⟩ w hw)

private theorem marked_rigid [T2Space X] (hc : CrowdedQuasicomponents X)
    {c : Branch → X} (hp : Placed M c) : RigidSpace (marked M c) := by
  constructor
  intro g
  apply Homeomorph.ext
  intro x
  change g x = x
  by_contra hn
  obtain ⟨A, B, ha, hb, hxa, hgb, hd⟩ := t2_separation (Ne.symm hn)
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp (ha.inter (hb.preimage g.continuous))
  obtain ⟨i, hi⟩ := hp U hu ⟨x.val, show x ∈ Subtype.val ⁻¹' U by rw [he]; exact ⟨hxa, hgb⟩⟩
  obtain ⟨w, hw⟩ := tips_ne M i
  let y : marked M c := ⟨(c i, w), fun j hj ↦ congrArg c (tip_unique M hw hj)⟩
  have hm {z : marked M c} (hz : z.val.2 ∈ tips M i) : z ∈ A ∩ g ⁻¹' B := by
    rw [← he]
    have h := hi _ hz
    rw [← z.property i hz] at h
    exact h
  exact disjoint_left.mp hd (hm (map_tip hc g (x := y) hw)).1 (hm (z := y) hw).2

open MarkerSpace

/-- A rigid Polish subspace of a product with the marked tree containing a
dense family of full slices and every point over the root piece. -/
public theorem thin_product [PolishSpace X] [Nonempty X] (hc : CrowdedQuasicomponents X)
    (A : Type) [TopologicalSpace A] [PolishSpace A] [Infinite A] [TotallySeparatedSpace A] :
    ∃ (S : Set (X × W A)) (P : Set (W A)), IsGδ S ∧ RigidSpace S ∧ Dense P ∧
      (∀ x, ∀ w ∈ P, (x, w) ∈ S) ∧ ∀ x a, (x, rootEmb A a) ∈ S := by
  obtain ⟨c, hp⟩ := placement (X := X) (marking A)
  refine ⟨_, _, marked_gdelta (marking A) c, marked_rigid _ hc hp, plain_dense (marking A),
    fun _ _ hw i hi ↦ (hw i hi).elim, ?_⟩
  intro x a i hi
  have he := vec_tip (marking A) (ν := []) (p := ⟨(emb A a, 0), ⟨a, rfl⟩, rfl⟩) hi
  · exact (List.cons_ne_nil _ _ he).elim

end

end TopologyByExample.OpenProblems.Solutions.OscillatingFan
