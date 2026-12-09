/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-!
# Resolution of TBE-OP-3956

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Topology Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3956

/-- The semidirect product `G^ℤ ⋊ ℤ` with the shift action. -/
def W (G : Type) := (ℤ → G) × ℤ

variable {G : Type} [Group G]

instance : Mul (W G) := ⟨fun p q => ((fun n => p.1 n * q.1 (n + p.2)), p.2 + q.2)⟩
instance : One (W G) := ⟨((fun _ => 1 : ℤ → G), (0 : ℤ))⟩
instance : Inv (W G) := ⟨fun p => ((fun n => (p.1 (n - p.2))⁻¹), -p.2)⟩

theorem mul_def (p q : W G) :
    p * q = (((fun n => p.1 n * q.1 (n + p.2)), p.2 + q.2) : (ℤ → G) × ℤ) := rfl
theorem one_def : (1 : W G) = (((fun _ => 1 : ℤ → G), (0 : ℤ)) : (ℤ → G) × ℤ) := rfl
theorem inv_def (p : W G) : p⁻¹ = (((fun n => (p.1 (n - p.2))⁻¹), -p.2) : (ℤ → G) × ℤ) := rfl

instance : Group (W G) where
  mul_assoc a b c := by
    change (_ : (ℤ → G) × ℤ) = _
    refine Prod.ext ?_ ?_
    · funext n
      change a.1 n * b.1 (n + a.2) * c.1 (n + (a.2 + b.2)) =
        a.1 n * (b.1 (n + a.2) * c.1 (n + a.2 + b.2))
      rw [mul_assoc, add_assoc]
    · change a.2 + b.2 + c.2 = a.2 + (b.2 + c.2)
      rw [add_assoc]
  one_mul a := by
    change (_ : (ℤ → G) × ℤ) = a
    refine Prod.ext ?_ ?_
    · funext n
      change 1 * a.1 (n + 0) = a.1 n
      simp
    · change 0 + a.2 = a.2
      simp
  mul_one a := by
    change (_ : (ℤ → G) × ℤ) = a
    refine Prod.ext ?_ ?_
    · funext n
      change a.1 n * 1 = a.1 n
      simp
    · change a.2 + 0 = a.2
      simp
  inv_mul_cancel a := by
    change (_ : (ℤ → G) × ℤ) = ((fun _ => 1 : ℤ → G), (0 : ℤ))
    refine Prod.ext ?_ ?_
    · funext n
      change (a.1 (n - a.2))⁻¹ * a.1 (n + -a.2) = 1
      rw [← sub_eq_add_neg]; simp
    · change -a.2 + a.2 = 0
      simp

variable [TopologicalSpace G]

instance : TopologicalSpace (W G) := inferInstanceAs (TopologicalSpace ((ℤ → G) × ℤ))

instance [T2Space G] : T2Space (W G) := inferInstanceAs (T2Space ((ℤ → G) × ℤ))

omit [Group G] in
/-- Continuity of `(k, x) ↦ x (n + k)`. -/
theorem continuous_shiftEval (n : ℤ) (s : ℤ → ℤ) :
    Continuous (fun p : ℤ × (ℤ → G) => p.2 (n + s p.1)) :=
  continuous_prod_of_discrete_left.2 fun a => continuous_apply (n + s a)

instance [IsTopologicalGroup G] : IsTopologicalGroup (W G) where
  continuous_mul := by
    change Continuous (fun pq : ((ℤ → G) × ℤ) × ((ℤ → G) × ℤ) =>
      (((fun n => pq.1.1 n * pq.2.1 (n + pq.1.2)), pq.1.2 + pq.2.2) : (ℤ → G) × ℤ))
    refine Continuous.prodMk (continuous_pi fun n => ?_) ?_
    · refine (continuous_apply n |>.comp (continuous_fst.comp continuous_fst)).mul ?_
      exact (continuous_shiftEval (G := G) n id).comp
        ((continuous_snd.comp continuous_fst).prodMk (continuous_fst.comp continuous_snd))
    · exact (continuous_snd.comp continuous_fst).add (continuous_snd.comp continuous_snd)
  continuous_inv := by
    change Continuous (fun p : (ℤ → G) × ℤ =>
      (((fun n => (p.1 (n - p.2))⁻¹), -p.2) : (ℤ → G) × ℤ))
    refine Continuous.prodMk (continuous_pi fun n => ?_) continuous_snd.neg
    refine Continuous.inv ?_
    have := (continuous_shiftEval (G := G) n (fun k => -k)).comp
        (continuous_snd.prodMk continuous_fst)
    simp only [sub_eq_add_neg]; exact this

/-- Embedding `G → W G` in coordinate `0`. -/
def e : G →* W G where
  toFun g := (((Pi.mulSingle (0 : ℤ) g : ℤ → G), (0 : ℤ)) : (ℤ → G) × ℤ)
  map_one' := by
    change ((((Pi.mulSingle (0 : ℤ) (1 : G) : ℤ → G), (0 : ℤ)) : (ℤ → G) × ℤ)) =
      ((fun _ => 1 : ℤ → G), (0 : ℤ))
    simp; rfl
  map_mul' g h := by
    change (_ : (ℤ → G) × ℤ) = (((fun n => (Pi.mulSingle (0 : ℤ) g : ℤ → G) n *
      (Pi.mulSingle (0 : ℤ) h : ℤ → G) (n + 0)), 0 + 0) : (ℤ → G) × ℤ)
    refine Prod.ext ?_ ?_
    · funext n; simp [Pi.mulSingle_mul]
    · simp

/-- The shift generator. -/
def t : W G := (((fun _ => 1 : ℤ → G), (1 : ℤ)) : (ℤ → G) × ℤ)

/-- Embedding a function at shift `0`. -/
def emb0 (x : ℤ → G) : W G := ((x, (0 : ℤ)) : (ℤ → G) × ℤ)

omit [TopologicalSpace G] in
theorem conj_t (x : ℤ → G) : t * emb0 x * t⁻¹ = emb0 (fun n => x (n + 1)) := by
  change (_ : (ℤ → G) × ℤ) = (_ : (ℤ → G) × ℤ)
  refine Prod.ext ?_ ?_
  · funext n
    change 1 * x (n + 1) * (1 : G)⁻¹ = x (n + 1)
    simp
  · change (1 : ℤ) + 0 + -1 = 0
    simp

omit [TopologicalSpace G] in
theorem shift_mem (S : Subgroup (W G)) (ht : t ∈ S) (x : ℤ → G) (hx : emb0 x ∈ S) (k : ℕ) :
    emb0 (fun n => x (n + k)) ∈ S := by
  induction k with
  | zero => simpa using hx
  | succ k ih =>
    have := S.mul_mem (S.mul_mem ht ih) (S.inv_mem ht)
    rw [conj_t] at this
    convert this using 3
    push_cast; ring_nf

open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory in
/-- Verified resolution of TBE-OP-3956. -/
public theorem proved : SigmaCompactGroupEmbedsInCompactlyGenerated := by
  intro G _ _ hG hT2 hσ
  let C : ℕ → Set G := compactCovering G
  let box : Set (ℤ → G) := Set.pi univ (fun n => insert 1 (C n.toNat))
  let K : Set (W G) := insert t (emb0 '' box)
  let S := Subgroup.closure K
  have htS : t ∈ S := Subgroup.subset_closure (mem_insert _ _)
  have hsingle : ∀ (m : ℕ) (g : G), g ∈ C m → emb0 (Pi.mulSingle (m : ℤ) g) ∈ S := by
    intro m g hg
    refine Subgroup.subset_closure (mem_insert_of_mem _ ⟨_, ?_, rfl⟩)
    intro n _
    by_cases h : n = m
    · subst h; simp [hg]
    · simp [Pi.mulSingle_eq_of_ne h]
  have he : ∀ g, e g ∈ S := by
    intro g
    obtain ⟨m, hm⟩ := mem_iUnion.1 (by rw [iUnion_compactCovering]; trivial : g ∈ ⋃ n, C n)
    have := shift_mem S htS _ (hsingle m g hm) m
    convert this using 1
    change (_ : (ℤ → G) × ℤ) = (_ : (ℤ → G) × ℤ)
    refine Prod.ext ?_ rfl
    funext n
    change (Pi.mulSingle (0 : ℤ) g : ℤ → G) n = (Pi.mulSingle (m : ℤ) g : ℤ → G) (n + m)
    simp [Pi.mulSingle_apply]
  have hemb0 : Continuous (emb0 : (ℤ → G) → W G) := by
    change Continuous (fun x : ℤ → G => ((x, (0 : ℤ)) : (ℤ → G) × ℤ))
    exact continuous_id.prodMk continuous_const
  have hecont : Continuous (e : G → W G) := by
    change Continuous (fun g : G => (((Pi.mulSingle (0 : ℤ) g : ℤ → G), (0 : ℤ)) : (ℤ → G) × ℤ))
    exact (continuous_mulSingle (A := fun _ : ℤ => G) 0).prodMk continuous_const
  let f : G →* S := (e).codRestrict S he
  refine ⟨S, inferInstance, inferInstance, f, inferInstance, inferInstance, ?_, ?_⟩
  · refine ⟨((↑) : S → W G) ⁻¹' K, ?_, ?_⟩
    · rw [Subtype.isCompact_iff, image_preimage_eq_inter_range, Subtype.range_coe,
        inter_eq_left.2 Subgroup.subset_closure]
      exact ((isCompact_univ_pi (X := fun _ : ℤ => G) fun n =>
        (isCompact_compactCovering G _).insert 1).image
        hemb0).insert t
    · intro H h1 hmul hinv hK
      let T : Subgroup S :=
        { carrier := H, one_mem' := h1, mul_mem' := fun ha hb => hmul _ ha _ hb,
          inv_mem' := fun ha => hinv _ ha }
      have hle : Subgroup.closure (((↑) : S → W G) ⁻¹' K) ≤ T := (Subgroup.closure_le T).2 hK
      rw [Subgroup.closure_closure_coe_preimage] at hle
      exact eq_univ_of_forall fun x => hle (Subgroup.mem_top x)
  · refine Function.LeftInverse.isEmbedding (f := fun s : S => (s : W G).1 0) (g := f) ?_ ?_ ?_
    · intro g
      change (Pi.mulSingle (0 : ℤ) g : ℤ → G) 0 = g
      simp
    · show Continuous (fun s : S => ((s : W G) : (ℤ → G) × ℤ).1 0)
      exact (continuous_apply 0).comp (continuous_fst.comp continuous_subtypeVal)
    · exact hecont.subtype_mk _

end TopologyByExample.OpenProblems.Solutions.TbeOp3956
