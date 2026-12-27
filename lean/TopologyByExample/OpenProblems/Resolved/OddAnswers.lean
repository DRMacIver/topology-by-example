/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.OddGraph
public import TopologyByExample.OpenProblems.Resolved.OddLefschetz
public import TopologyByExample.OpenProblems.Resolved.CubeSpectrum
public import TopologyByExample.OpenProblems.Resolved.CubeCells
public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Theorems.LeafBundle024
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# A closed manifold on which homeomorphisms but not all maps have fixed points

The quotient of the cubical space of the join of two pentagons by a finite group of sign changes
acting freely is a closed connected manifold of dimension four. Its rational homology has dimension
one in the degrees zero, one and two and vanishes in all other degrees, so by the Lefschetz theorem
every homeomorphism has a fixed point. On the other hand there is a map to the boundary of a square,
well defined up to a common sign, and a turn by a right angle followed by a map back into the
manifold gives a self-map without fixed points. As a closed connected manifold the space is
homogeneous.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.OddCube

open CubeManifold

section Homology

variable {V : Type} {adj : V → V → Prop} {S S' T : Set V} [DecidableEq V] {n : ℕ}

theorem iso_congr (h : ∀ v ∈ T, v ∈ S ↔ v ∈ S') : Iso adj T S n = Iso adj T S' n := by
  ext z
  exact forall_congr' fun v ↦ forall_congr' fun hv ↦ by rw [h v hv]

theorem vanish_of_iso (h : Iso adj T S n = ⊥) : Vanish adj T S n := by
  intro z h1 h2
  have : z ∈ Iso adj T S n := fun v hv ↦ ⟨h1 v hv, h2 v hv⟩
  rwa [h, Submodule.mem_bot] at this

/-- A part equivalent to a vanishing one vanishes. -/
theorem vanish_of_equiv {T₀ S₀ : Set V} (e : Nonempty (Iso adj T S n ≃ₗ[ℚ] Iso adj T₀ S₀ n))
    (h : Iso adj T₀ S₀ n = ⊥) : Vanish adj T S n := by
  obtain ⟨e⟩ := e
  refine vanish_of_iso ((Submodule.eq_bot_iff _).mpr fun z hz ↦ ?_)
  have h1 := (e ⟨z, hz⟩).property
  rw [Submodule.eq_bot_iff] at h
  exact congrArg Subtype.val (e.injective ((Subtype.ext (h _ h1)).trans (map_zero e).symm))

theorem iso_bot_of_subsingleton (h : Subsingleton (SingularHomology ℚ (Cubes adj T) n)) :
    Iso adj T S n = ⊥ :=
  (Submodule.eq_bot_iff _).mpr fun _ _ ↦ Subsingleton.elim _ _

theorem iso_bot_of_card {T₀ : Finset V} (h : T₀.card ≤ 1) (hn : 1 ≤ n) :
    Iso adj (↑T₀ : Set V) S n = ⊥ :=
  iso_eq_bot (vanish_of_subsingleton
    (fun a ha b hb ↦ Finset.card_le_one.mp h a ha b hb) hn)

end Homology

theorem circle_nonadjacent : (4 : Vert) ≠ 8 ∧ ¬graph 4 8 ∧ ¬graph 8 4 := by decide

theorem table_vanish {p : Finset Vert × Finset Vert × List (Vert × Option Vert)}
    (hp : p ∈ table) {n : ℕ} (hn : 1 ≤ n) : Vanish graph univ (↑p.1 : Set Vert) n := by
  obtain ⟨h1, h2⟩ := table_check p hp
  have := equiv_of_reduce (n := n) p.1 p.2.1 p.2.2 Finset.univ h2
  rw [Finset.coe_univ] at this
  exact vanish_of_equiv this (iso_bot_of_card h1 hn)

theorem corners : (↑({0, 1, 6, 7} : Finset Vert) : Set Vert) = ({0, 1} : Set Vert) ∪ {6, 7} := by
  ext v
  simp only [Finset.coe_insert, Finset.coe_singleton, mem_union, mem_insert_iff,
    mem_singleton_iff]
  tauto

theorem ring_equiv (n : ℕ) : Nonempty (Iso graph univ (↑ring : Set Vert) n ≃ₗ[ℚ]
    Iso graph ({4, 8} : Set Vert) {4, 8} n) := by
  have := equiv_of_reduce (n := n) ring {4, 8} _ Finset.univ ring_check
  have hc : Iso graph ({4, 8} : Set Vert) (↑ring : Set Vert) n =
      Iso graph ({4, 8} : Set Vert) {4, 8} n := iso_congr (by
    rintro v (rfl | rfl) <;> simp [ring])
  rw [Finset.coe_univ, Finset.coe_pair, hc] at this
  exact this

theorem torus_equiv (n : ℕ) : Nonempty (Iso graph univ (↑torus : Set Vert) n ≃ₗ[ℚ]
    Iso graph (({0, 1} : Set Vert) ∪ {6, 7}) (({0, 1} : Set Vert) ∪ {6, 7}) n) := by
  have := equiv_of_reduce (n := n) torus {0, 1, 6, 7} _ Finset.univ torus_check
  have hc : Iso graph (({0, 1} : Set Vert) ∪ {6, 7}) (↑torus : Set Vert) n =
      Iso graph (({0, 1} : Set Vert) ∪ {6, 7}) (({0, 1} : Set Vert) ∪ {6, 7}) n := iso_congr (by
    rintro v ((rfl | rfl) | (rfl | rfl)) <;> simp [torus])
  rw [Finset.coe_univ, corners, hc] at this
  exact this

theorem ring_part : Iso graph ({4, 8} : Set Vert) {4, 8} 1 = ⊤ := by
  refine iso_eq_top (circle_one circle_nonadjacent.1 circle_nonadjacent.2.1
    circle_nonadjacent.2.2) fun S' hS hne ↦ ?_
  classical
  let s : Finset Vert := {v | v ∈ S'}
  have hs : (↑s : Set Vert) = S' := by ext v; simp [s]
  obtain ⟨p, _, h1, h2⟩ := ring_parts_check s
    (Finset.mem_powerset.mpr fun v hv ↦ by
      have : v ∈ S' := by simpa [s] using hv
      simpa using hS this)
    fun h ↦ hne (by rw [← hs, h, Finset.coe_pair])
  have := equiv_of_reduce (n := 1) s p.1 p.2 _ h2
  rw [hs, Finset.coe_pair] at this
  exact vanish_of_equiv this (iso_bot_of_card h1 le_rfl)

theorem torus_part : Iso graph (({0, 1} : Set Vert) ∪ {6, 7}) (({0, 1} : Set Vert) ∪ {6, 7}) 2 =
    ⊤ := by
  refine iso_eq_top square.homology_two fun S' hS hne ↦ ?_
  classical
  let s : Finset Vert := {v | v ∈ S'}
  have hs : (↑s : Set Vert) = S' := by ext v; simp [s]
  have ht := corners
  obtain ⟨p, _, h1, h2⟩ := parts_check s
    (Finset.mem_powerset.mpr fun v hv ↦ by
      have : v ∈ S' := by simpa [s] using hv
      have := hS this
      rw [← ht] at this
      exact Finset.mem_coe.mp this)
    fun h ↦ hne (by rw [← hs, h, ht])
  have := equiv_of_reduce (n := 2) s p.1 p.2 _ h2
  rw [hs, ht] at this
  refine vanish_of_equiv this ?_
  rcases h1 with h | h | h
  · exact iso_bot_of_card h one_le_two
  · rw [h, Finset.coe_pair]
    exact iso_bot_of_subsingleton
      (circle_high square.first.1 square.first.2.1 square.first.2.2 le_rfl)
  · rw [h, Finset.coe_pair]
    exact iso_bot_of_subsingleton
      (circle_high square.second.1 square.second.2.1 square.second.2.2 le_rfl)

/-- The manifold. -/
abbrev Odd : Type := Base graph group

theorem ring_vanish {n : ℕ} (hn : 2 ≤ n) : Vanish graph univ (↑ring : Set Vert) n :=
  vanish_of_equiv (ring_equiv n) (iso_bot_of_subsingleton
    (circle_high circle_nonadjacent.1 circle_nonadjacent.2.1 circle_nonadjacent.2.2 hn))

theorem torus_vanish {n : ℕ} (hn : n = 1 ∨ 3 ≤ n) :
    Vanish graph univ (↑torus : Set Vert) n := by
  refine vanish_of_equiv (torus_equiv n) ?_
  rcases hn with rfl | hn
  · exact iso_eq_bot square.vanish_one
  · exact iso_bot_of_subsingleton (square.homology_high hn)

theorem homology_one : Module.finrank ℚ (SingularHomology ℚ Odd 1) = 1 := by
  obtain ⟨e⟩ := base_homology (n := 1) group_free ring ring_trivial fun t ht ↦ by
    by_cases h : t = torus
    · right; rw [h]; exact torus_vanish (Or.inl rfl)
    · refine (characters t ht h).imp_right ?_
      rintro ⟨p, hp, rfl⟩
      exact table_vanish hp le_rfl
  obtain ⟨e'⟩ := ring_equiv 1
  rw [← e.finrank_eq, e'.finrank_eq, ring_part, finrank_top]
  exact circle_one circle_nonadjacent.1 circle_nonadjacent.2.1 circle_nonadjacent.2.2

theorem homology_two : Module.finrank ℚ (SingularHomology ℚ Odd 2) = 1 := by
  obtain ⟨e⟩ := base_homology (n := 2) group_free torus torus_trivial fun t ht ↦ by
    by_cases h : t = ring
    · right; rw [h]; exact ring_vanish le_rfl
    · refine (characters t h ht).imp_right ?_
      rintro ⟨p, hp, rfl⟩
      exact table_vanish hp one_le_two
  obtain ⟨e'⟩ := torus_equiv 2
  rw [← e.finrank_eq, e'.finrank_eq, torus_part, finrank_top]
  exact square.homology_two

theorem homology_high (n : ℕ) (hn : 2 < n) : Subsingleton (SingularHomology ℚ Odd n) := by
  refine base_vanish group_free fun t ↦ ?_
  by_cases h : t = ring
  · right; rw [h]; exact ring_vanish hn.le
  · by_cases h' : t = torus
    · right; rw [h']; exact torus_vanish (Or.inr hn)
    · refine (characters t h h').imp_right ?_
      rintro ⟨p, hp, rfl⟩
      exact table_vanish hp (by omega)

section Turn

/-- The map of the cubical space which turns the boundary of a square by a right angle. -/
noncomputable def quarterFun (x : Vert → ℝ) (v : Vert) : ℝ :=
  if v = 8 then -(x 4 * x 6) else if v = 4 ∨ v = 9 then x 8 else 1

theorem quarter_mem (x : Full graph) : quarterFun x.val ∈ Cubes graph univ := by
  have h8 := x.property.1 8
  have h46 : |-(x.val 4 * x.val 6)| ≤ 1 := by
    rw [abs_neg, abs_mul]
    exact (mul_le_mul (x.property.1 4) (x.property.1 6) (abs_nonneg _)
      zero_le_one).trans_eq (one_mul 1)
  have hb (v : Vert) : |quarterFun x.val v| ≤ 1 := by
    unfold quarterFun
    split_ifs
    · exact h46
    · exact h8
    · simp
  by_cases h : |x.val 8| = 1
  · refine mem_of_clique {8} hb (fun v hv ↦ absurd (mem_univ v) hv)
      (fun u hu v hv huv ↦ absurd (hu.trans hv.symm) huv) fun v hv ↦ ?_
    by_contra hc
    have hc' : v ≠ 8 := hc
    apply hv
    simp only [quarterFun, hc', ite_false]
    split_ifs
    · exact h
    · simp
  · have h4 : |x.val 4| = 1 := by
      by_contra hc
      exact circle_nonadjacent.2.1 (x.property.2.2 4 8 (by decide) hc h)
    have h6 : |x.val 6| = 1 := by
      by_contra hc
      exact absurd (x.property.2.2 6 8 (by decide) hc h) (by decide)
    refine mem_of_clique {4, 9} hb (fun v hv ↦ absurd (mem_univ v) hv) ?_ fun v hv ↦ ?_
    · rintro u (rfl | rfl) v (rfl | rfl) huv
      · exact absurd rfl huv
      · decide
      · decide
      · exact absurd rfl huv
    · by_contra hc
      have hc' : ¬(v = 4 ∨ v = 9) := hc
      apply hv
      simp only [quarterFun, hc', ite_false]
      split_ifs
      · rw [abs_neg, abs_mul, h4, h6, one_mul]
      · simp

/-- The turn of the cubical space. -/
noncomputable def quarter (x : Full graph) : Full graph := ⟨quarterFun x.val, quarter_mem x⟩

theorem quarter_continuous : Continuous quarter := by
  have hc (u : Vert) : Continuous fun x : Full graph ↦ x.val u :=
    (continuous_apply u).comp continuous_subtypeVal
  refine Continuous.subtype_mk (continuous_pi fun v ↦ ?_) _
  unfold quarterFun
  split_ifs
  · exact ((hc 4).mul (hc 6)).neg
  · exact hc 8
  · exact continuous_const

theorem ring_sign {g : Vert → ℤˣ} (hg : g ∈ group) :
    ((g 4 : ℤ) : ℝ) * ((g 6 : ℤ) : ℝ) = ((g 8 : ℤ) : ℝ) := by
  have h := ring_trivial g hg
  have h1 : g 4 * (g 6 * g 8) = 1 := by simpa [ring] using h
  have h2 : g 4 * g 6 = g 8 := by
    calc g 4 * g 6 = g 4 * (g 6 * g 8) * g 8 := by
          rw [mul_assoc, mul_assoc, Int.units_mul_self, mul_one]
      _ = g 8 := by rw [h1, one_mul]
  exact_mod_cast congrArg (fun u : ℤˣ ↦ ((u : ℤ) : ℝ)) h2

theorem quarter_smul {g : Vert → ℤˣ} (hg : g ∈ group) (x : Full graph) :
    ∃ h ∈ group, quarter (g • x) = h • quarter x := by
  have hs := ring_sign hg
  have h1 : quarterFun (g • x).val 8 = ((g 8 : ℤ) : ℝ) * quarterFun x.val 8 := by
    simp only [quarterFun, ite_true, smul_val]
    linear_combination (-(x.val 4 * x.val 6)) * hs
  have h2 (v : Vert) (hv : v = 4 ∨ v = 9) :
      quarterFun (g • x).val v = ((g 8 : ℤ) : ℝ) * quarterFun x.val v := by
    have hv' : v ≠ 8 := by rintro rfl; revert hv; decide
    simp only [quarterFun, hv', hv, ite_true, ite_false, smul_val]
  have h3 (v : Vert) (hv : ¬(v = 4 ∨ v = 9)) (hv' : v ≠ 8) (y : Full graph) :
      quarterFun y.val v = 1 := by simp only [quarterFun, hv, hv', ite_false]
  rcases Int.units_eq_one_or (g 8) with e | e
  · refine ⟨1, group.one_mem, ?_⟩
    rw [one_smul]
    refine Subtype.ext (funext fun v ↦ ?_)
    change quarterFun (g • x).val v = quarterFun x.val v
    by_cases a : v = 8
    · rw [a, h1, e]; simp
    · by_cases b : v = 4 ∨ v = 9
      · rw [h2 v b, e]; simp
      · rw [h3 v b a, h3 v b a]
  · refine ⟨word {4, 8, 9}, word_mem _ (List.mem_cons_self ..), ?_⟩
    refine Subtype.ext (funext fun v ↦ ?_)
    rw [smul_val]
    change quarterFun (g • x).val v = _ * quarterFun x.val v
    by_cases a : v = 8
    · rw [a, h1, e]; simp [word]
    · by_cases b : v = 4 ∨ v = 9
      · rw [h2 v b, e]
        rcases b with rfl | rfl <;> simp [word]
      · rw [h3 v b a, h3 v b a, word, ite_eq_right (by simp; tauto)]
        simp

/-- The self-map of the manifold without fixed points. -/
noncomputable def move : Odd → Odd :=
  Quotient.map quarter fun x y h ↦ by
    obtain ⟨g, hg⟩ := MulAction.orbitRel_apply.mp h
    obtain ⟨k, hk, e⟩ := quarter_smul g.property y
    refine MulAction.orbitRel_apply.mpr ⟨⟨k, hk⟩, ?_⟩
    rw [← hg]
    exact e.symm

theorem move_continuous : Continuous move :=
  continuous_quot_lift _ (continuous_quot_mk.comp quarter_continuous)

theorem move_ne (p : Odd) : move p ≠ p := by
  obtain ⟨x, rfl⟩ := Quotient.exists_rep p
  intro h
  obtain ⟨g, hg⟩ := MulAction.orbitRel_apply.mp (Quotient.exact h)
  have hv (v : Vert) : ((g.val v : ℤ) : ℝ) * x.val v = quarterFun x.val v :=
    congrFun (congrArg Subtype.val hg) v
  have hs := ring_sign g.property
  have a4 : ((g.val 4 : ℤ) : ℝ) * x.val 4 = x.val 8 := (hv 4).trans (by simp [quarterFun])
  have a6 : ((g.val 6 : ℤ) : ℝ) * x.val 6 = 1 := (hv 6).trans (by simp [quarterFun])
  have a8 : ((g.val 8 : ℤ) : ℝ) * x.val 8 = -(x.val 4 * x.val 6) :=
    (hv 8).trans (by simp [quarterFun])
  have sq (v : Vert) : ((g.val v : ℤ) : ℝ) * ((g.val v : ℤ) : ℝ) = 1 := by
    rcases Int.units_eq_one_or (g.val v) with e | e <;> rw [e] <;> norm_num
  have h8 : x.val 8 = 0 := by
    have : x.val 4 * x.val 6 = ((g.val 8 : ℤ) : ℝ) * x.val 8 := by
      rw [← hs, ← a4]
      linear_combination (-(x.val 4 * x.val 6)) * sq 6 +
        x.val 4 * ((g.val 6 : ℤ) : ℝ) * a6 - ((g.val 6 : ℤ) : ℝ) * x.val 4 * sq 4
    have h0 : ((g.val 8 : ℤ) : ℝ) * x.val 8 = 0 := by linarith
    have := sq 8
    rcases mul_eq_zero.mp h0 with e | e
    · rw [e] at this; norm_num at this
    · exact e
  have h4 : x.val 4 = 0 := by
    rw [h8] at a4
    have := sq 4
    rcases mul_eq_zero.mp a4 with e | e
    · rw [e] at this; norm_num at this
    · exact e
  exact circle_nonadjacent.2.1 (x.property.2.2 4 8 (by decide) (by simp [h4]) (by simp [h8]))

end Turn

theorem odd_cw : CWComplexSpace Odd := cwComplexSpace group_free

theorem odd_connected : PathConnectedSpace Odd := by
  have := pathConnected (adj := graph) (S := univ)
  exact (Quotient.mk_surjective (s := MulAction.orbitRel group (Full graph))).pathConnectedSpace
    continuous_quot_mk

theorem odd_homogeneous : HomogeneousSpace Odd := by
  have := odd_connected
  exact LocalModels.homogeneous (LocalModels.dimension (base_manifold group_free fanHomeo))

/-- On a homogeneous finite complex every homeomorphism can have a fixed point although some
continuous self-map has none. -/
theorem op11639 : FrontierMined.CWObstructionRowMUA11639 := by
  have := odd_connected
  have := odd_cw
  refine ⟨Odd, inferInstance, odd_cw, inferInstance, inferInstance, fun h ↦ ?_,
    odd_homogeneous, homeomorph_fixed homology_one homology_two homology_high⟩
  obtain ⟨p, hp⟩ := h.out move move_continuous
  exact move_ne p hp

end TopologyByExample.OpenProblems.Resolved.OddCube
