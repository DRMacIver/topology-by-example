/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpRowsTight
public import TopologyByExample.OpenProblems.Resolved.CpRowsBlocks
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Spaces.OrdinalPatchGuess

/-!
# A countable set of evaluations suffices

Use the finite block argument from E. Reznichenko, arXiv:2611.04911,
Theorem 1.3. Each earlier pair of functions agrees on the points preceding
its own index. Crossing blocks would give a free sequence in a finite power
of the compactum, which is countably tight by the selection theorem.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SelectCp

open CompactHausdorff

variable {X : Type} [TopologicalSpace X] {K : Set (CpSpace X)}

private theorem power [LindelofSpace X] (h : SetTheory.PFA) (hk : IsCompact K) (m : ℕ) :
    CountablyTightSpace (Fin m × Bool → K) := by
  have : T2Space (CpSpace X) := by unfold CpSpace; infer_instance
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let f (z : Fin m × Bool → K) (a : (Fin m × Bool) × X) := (z a.1).val.val a.2
  refine tight h f (fun z ↦ continuous_prod_of_discrete_left.mpr fun j ↦ (z j).val.prop)
    (fun a ↦ ((eval a.2).comp continuous_subtypeVal).comp (continuous_apply a.1)) ?_
  intro z w e
  exact funext fun i ↦ Subtype.ext (Subtype.ext (funext fun x ↦ congrFun e (i, x)))

private theorem impossible [HereditarilyLindelofSpace X] (h : SetTheory.PFA) (hk : IsCompact K)
    (x : OmegaOne → X) (f g : OmegaOne → K) {t : ℝ} (ht : 0 < t)
    (he : ∀ a b, a < b → (f b).val.val (x a) = (g b).val.val (x a))
    (hne : ∀ a, t < dist ((f a).val.val (x a)) ((g a).val.val (x a))) : False := by
  classical
  let V (a : OmegaOne) := {u | t < dist ((f a).val.val u) ((g a).val.val u)}
  have ho (a) : IsOpen (V a) :=
    isOpen_lt continuous_const ((f a).val.prop.dist (g a).val.prop)
  have hx (a b) (hab : a < b) : x a ∉ V b := by simp [V, he a b hab, ht.le]
  obtain ⟨m, p, hb, hc⟩ := blocks h ho hne hx
  let Z := Fin m × Bool → K
  let y (a : OmegaOne) : Z := fun i ↦ if i.2 then f (p a i.1) else g (p a i.1)
  let d (i : Fin m) (u : X) (z : Z) :=
    dist ((z (i, true)).val.val u) ((z (i, false)).val.val u)
  have cd (i : Fin m) (u : X) : Continuous (d i u) :=
    (((eval u).comp continuous_subtypeVal).comp (continuous_apply (i, true))).dist
      (((eval u).comp continuous_subtypeVal).comp (continuous_apply (i, false)))
  let e := OrdinalPatches.Construction.indexIso
  let w := fun a ↦ y (succ (e a))
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  refine not_countablyTightSpace_of_isFreeSeq (x := w) ?_ (power h hk m)
  intro a
  let C : Set Z := ⋃ i : Fin m, ⋃ j : Fin m, {z | t ≤ d i (x (p (e a) j)) z}
  let B : Set Z := ⋂ i : Fin m, ⋂ j : Fin m, {z | d i (x (p (e a) j)) z = 0}
  have cl : IsClosed C := isClosed_iUnion_of_finite fun _ ↦
    isClosed_iUnion_of_finite fun _ ↦ isClosed_le continuous_const (cd _ _)
  have cr : IsClosed B := isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
    isClosed_eq (cd _ _) continuous_const
  have hdis : Disjoint C B := by
    refine disjoint_left.mpr fun z hz h' ↦ ?_
    obtain ⟨i, j, hij⟩ := mem_iUnion₂.mp hz
    have heq : d i (x (p (e a) j)) z = 0 := mem_iInter₂.mp h' i j
    exact ht.not_ge (le_trans hij heq.le)
  refine hdis.mono (closure_minimal ?_ cl) (closure_minimal ?_ cr)
  · rintro _ ⟨b, hab, rfl⟩
    obtain ⟨i, j, hij⟩ := hc _ _ (succ_le_of_lt (e.strictMono (mem_Iio.mp hab)))
    refine mem_iUnion₂.mpr ⟨i, j, ?_⟩
    exact le_of_lt (show t < d i (x (p (e a) j)) (w b) from hij)
  · rintro _ ⟨b, hab, rfl⟩
    refine mem_iInter₂.mpr fun i j ↦ ?_
    have heq := he _ _ (hb _ _ ((e.monotone (mem_Ici.mp hab)).trans_lt (lt_succ _)) j i)
    change d i (x (p (e a) j)) (w b) = 0
    simp [w, y, d, heq]

private theorem approx [HereditarilyLindelofSpace X] (h : SetTheory.PFA) (hk : IsCompact K)
    {t : ℝ} (ht : 0 < t) :
    ∃ A : Set X, A.Countable ∧ ∀ f g : K, (∀ x ∈ A, f.val.val x = g.val.val x) →
      ∀ x, dist (f.val.val x) (g.val.val x) ≤ t := by
  classical
  by_contra! hn
  let I := {A : Set X // A.Countable}
  choose f g he u hu using fun A : I ↦ hn A.val A.prop
  let hist (a : OmegaOne) (r : ∀ b < a, X) : I :=
    ⟨range fun b : Iio a ↦ r b b.prop, by
      have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
      exact countable_range _⟩
  let x : OmegaOne → X := wellFounded_lt.fix fun a r ↦ u (hist a r)
  let A := fun a ↦ hist a (fun b _ ↦ x b)
  have ex (a) : x a = u (A a) := WellFounded.fix_eq _ _ _
  refine impossible h hk x (fun a ↦ f (A a)) (fun a ↦ g (A a)) ht ?_ ?_
  · exact fun a b hab ↦ he (A b) _ ⟨⟨a, hab⟩, rfl⟩
  · intro a
    rw [ex a]
    exact hu _

/-- Under PFA compact subspaces over hereditarily Lindelöf domains have
a countable base, obtained by restriction to countably many coordinates. -/
theorem second [HereditarilyLindelofSpace X] (h : SetTheory.PFA) (hk : IsCompact K) :
    SecondCountableTopology K := by
  choose A ha hA using fun n ↦ approx h hk (Nat.one_div_pos_of_nat (n := n))
  let S := ⋃ n, A n
  have : Countable S := (countable_iUnion ha).to_subtype
  let r (f : K) (s : S) := f.val.val s.val
  have cr : Continuous r := continuous_pi fun s ↦ (eval s.val).comp continuous_subtypeVal
  have ir : Injective r := by
    intro f g eq
    refine Subtype.ext (Subtype.ext (funext fun x ↦ ?_))
    by_contra hn
    obtain ⟨n, hn'⟩ := exists_nat_one_div_lt (dist_pos.mpr hn)
    exact hn'.not_ge (hA n f g (fun u hu ↦ congrFun eq ⟨u, mem_iUnion.mpr ⟨n, hu⟩⟩) x)
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  exact (cr.isClosedEmbedding ir).isEmbedding.secondCountableTopology

end TopologyByExample.OpenProblems.Resolved.SelectCp
