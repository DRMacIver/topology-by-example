/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.TamePieces.Space
public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import Mathlib.RingTheory.Finiteness.Cardinality
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.Dynamics.PeriodicPts.Lemmas

/-!
# Spaces whose homeomorphisms are piecewise translations

Let `W` be the punctured Cantor group with the coarse topology of the previous file. Its
homeomorphisms move the points by finitely many amounts, so each orbit lies in a coset of a finite
group and all homeomorphisms have finite order. They are the identity near `0`. Exchanging two
small cylinders shows that `W` is homogeneous and strongly locally homogeneous. Any two nonempty
open sets of `W` meet.

The sum of two copies of `W` is still strongly locally homogeneous and has periodic homeomorphisms,
but it is not doubly transitive because its components are preserved. In the product `W × W` the
closed irreducible sets are the points, the rows, the columns and the whole space. So every
homeomorphism is a product of two homeomorphisms of `W`, possibly followed by the exchange of the
coordinates. All of them are periodic and have fixed points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

open Set Function Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.TamePieces

open TopologyByExample.TamePieces

/-! ### Piecewise translations -/

/-- A map that moves points by finitely many amounts has finite order. -/
private theorem exists_period {g : C ≃ₜ C} (h : Piecewise g) :
    ∃ n : ℕ, 0 < n ∧ ∀ x, (g : C → C)^[n] x = x := by
  let V := Submodule.span (ZMod 2) (range fun x ↦ x + g x)
  have hfg : Module.Finite (ZMod 2) V := Module.Finite.span_of_finite _ h.2
  have hV : Finite V := Module.finite_of_finite (ZMod 2)
  have := Fintype.ofFinite V
  have h1 : ∀ x k, x + (g : C → C)^[k] x ∈ V := by
    intro x k
    induction k with
    | zero => simp [add_self]
    | succ k ih =>
      rw [iterate_succ_apply']
      have h2 := V.add_mem ih (Submodule.subset_span (mem_range_self ((g : C → C)^[k] x)))
      have h3 : ∀ a b c : C, a + b + (b + c) = a + c := fun a b c ↦ by
        rw [add_assoc, ← add_assoc b, add_self, zero_add]
      rwa [h3] at h2
  refine ⟨(Fintype.card V).factorial, Nat.factorial_pos _, fun x ↦ ?_⟩
  obtain ⟨i, j, hij, he⟩ := Fintype.exists_ne_map_eq_of_card_lt
    (fun k : Fin (Fintype.card V + 1) ↦ (⟨_, h1 x k⟩ : V)) (by simp)
  have he' : (g : C → C)^[i] x = (g : C → C)^[j] x := add_left_cancel (congrArg Subtype.val he)
  wlog hlt : i < j generalizing i j
  · exact this j i hij.symm he.symm he'.symm (lt_of_le_of_ne (not_lt.1 hlt) hij.symm)
  have h3 : IsPeriodicPt g (j - i : ℕ) x := by
    have h4 : (g : C → C)^[i] ((g : C → C)^[j - i] x) = (g : C → C)^[i] x := by
      rw [← iterate_add_apply, Nat.add_sub_cancel' hlt.le, he']
    exact g.injective.iterate _ h4
  have h5 : 0 < (j : ℕ) - i := Nat.sub_pos_of_lt hlt
  exact h3.trans_dvd (Nat.dvd_factorial h5 (by omega))

/-- Exchange of two cylinders. -/
private theorem exists_exchange {O : Set C} (hO : IsOpen O) (h0 : (0 : C) ∉ O) {a b : C}
    (ha : a ∈ O) (hb : b ∈ O) :
    ∃ g : C ≃ₜ C, Piecewise g ∧ g a = b ∧ ∀ x ∉ O, g x = x := by
  classical
  obtain ⟨m, hm⟩ := exists_cyl_subset hO ha
  obtain ⟨n, hn⟩ := exists_cyl_subset hO hb
  let N := max m n
  let M : Set C := cyl N a ∪ cyl N b
  have hMO : M ⊆ O := union_subset ((cyl_anti (le_max_left m n) (mem_cyl m a)).trans hm)
    ((cyl_anti (le_max_right m n) (mem_cyl n b)).trans hn)
  have hM : IsClopen M := (isClopen_cyl _ _).union (isClopen_cyl _ _)
  have h1 : ∀ a b x : C, x ∈ cyl N a → x + (a + b) ∈ cyl N b := by
    intro a b x hx k hk
    have h2 : x + (a + b) = b + (x + a) := by rw [← add_assoc, add_comm]
    have h3 : (x + a) k = 0 := by
      change x k + a k = 0
      rw [hx k hk]; exact CharTwo.add_self_eq_zero _
    rw [h2]
    change b k + (x + a) k = b k
    rw [h3, add_zero]
  have h2 : ∀ x ∈ M, x + (a + b) ∈ M := by
    rintro x (hx | hx)
    · exact .inr (h1 a b x hx)
    · rw [add_comm a b]; exact .inl (h1 b a x hx)
  let f : C → C := fun x ↦ if x ∈ M then x + (a + b) else x
  have hf : Continuous f := by
    refine continuous_if (fun x hx ↦ ?_) (by fun_prop) continuous_id.continuousOn
    have : frontier M = ∅ := hM.frontier_eq
    exact (this ▸ hx : x ∈ (∅ : Set C)).elim
  have hff : ∀ x, f (f x) = x := by
    intro x
    by_cases hx : x ∈ M
    · simp only [f, hx, h2 x hx, ite_true]
      rw [add_assoc, add_self, add_zero]
    · simp only [f, hx, ite_false]
  let g : C ≃ₜ C := ⟨⟨f, f, hff, hff⟩, hf, hf⟩
  have hg : ∀ x ∉ O, g x = x := fun x hx ↦ ite_eq_right fun h ↦ hx (hMO h)
  refine ⟨g, ⟨hg 0 h0, (toFinite {0, a + b}).subset ?_⟩, ?_, hg⟩
  · rintro _ ⟨x, rfl⟩
    by_cases hx : x ∈ M
    · right
      change x + f x = a + b
      simp only [f, hx, ite_true]
      rw [← add_assoc, add_self, zero_add]
    · left
      change x + f x = 0
      simp only [f, hx, ite_false]
      exact add_self x
  · change f a = b
    simp only [f, show a ∈ M from .inl (mem_cyl N a), ite_true]
    rw [← add_assoc, add_self, zero_add]

/-! ### The coarse space -/

private theorem isOpen_image {U : Set W} (hU : IsOpen U) : IsOpen (val '' U) := by
  refine isOpenEmbedding_val.isOpenMap _ ?_
  rcases isClosed_iff.1 hU.isClosed_compl with h | h
  · rw [compl_univ_iff.1 h]; exact isOpen_empty
  · exact isClosed_compl_iff.1 h.1

private theorem exists_swap {U : Set W} (hU : IsOpen U) {a b : W} (ha : a ∈ U) (hb : b ∈ U) :
    ∃ σ : W ≃ₜ W, σ a = b ∧ ∀ x ∉ U, σ x = x := by
  obtain ⟨g, hg, hab, hx⟩ := exists_exchange (isOpen_image hU)
    (by rintro ⟨x, -, hx⟩; exact val_ne x hx) (mem_image_of_mem val ha) (mem_image_of_mem val hb)
  obtain ⟨σ, hσ⟩ := exists_homeo hg
  refine ⟨σ, val_injective ((hσ a).trans hab), fun x hxU ↦ val_injective ((hσ x).trans (hx _ ?_))⟩
  exact fun h ↦ hxU (val_injective.mem_set_image.1 h)

public instance : T1Space W := ⟨fun x ↦ isClosed_iff.2 (.inr (tame_singleton x))⟩

private instance : StronglyLocallyHomogeneousSpace W :=
  ⟨fun _ U hU hx ↦ ⟨U, hU, hx, Subset.rfl, fun _ ha _ hb ↦ exists_swap hU ha hb⟩⟩

public instance : HomogeneousSpace W :=
  ⟨fun a b ↦ (exists_swap isOpen_univ (mem_univ a) (mem_univ b)).imp fun _ h ↦ h.1⟩

public instance : TorsionHomeomorphismGroup W := by
  refine ⟨fun σ ↦ ?_⟩
  obtain ⟨g, hg, h⟩ := exists_piecewise σ
  obtain ⟨n, hn, hn'⟩ := exists_period hg
  refine ⟨n, hn, funext fun x ↦ val_injective ?_⟩
  have h1 : Semiconj val σ g := h
  exact (h1.iterate_right n x).trans (hn' _)

public instance : Uncountable W := by
  rw [← not_countable_iff]
  exact fun h ↦ not_countable_univ (countable_univ_iff.2 h)

public theorem exists_other (σ : W ≃ₜ W) : ∃ x, σ x = x := by
  obtain ⟨g, hg, h⟩ := exists_piecewise σ
  have h1 : IsOpen {x : C | x + g x ∉ (range fun x ↦ x + g x) \ {0}} :=
    (hg.2.sdiff.isClosed.isOpen_compl).preimage (continuous_id.add g.continuous)
  obtain ⟨n, hn⟩ := exists_cyl_subset h1 (a := 0) (by simp [hg.1])
  let x : C := fun k ↦ if k = n then 1 else 0
  have hx : x ≠ 0 := fun h ↦ by
    have h2 : x n = 1 := ite_eq_left rfl
    exact one_ne_zero (h2.symm.trans (congrFun h n))
  have h2 := hn (show x ∈ cyl n 0 from fun k hk ↦ ite_eq_right hk.ne)
  have h3 : x + g x = 0 := by
    by_contra h4
    exact h2 ⟨mem_range_self x, h4⟩
  refine ⟨(⟨x, hx⟩ : Y), val_injective ((h _).trans ?_)⟩
  change g x = x
  have := add_eq_iff.1 h3
  rw [zero_add] at this
  exact this.symm

/-- Closed irreducible sets are points or everything. -/
public theorem irreducible_cases {E : Set W} (hE : IsClosed E) (hi : IsPreirreducible E) :
    E.Subsingleton ∨ E = univ := by
  rcases isClosed_iff.1 hE with h | h
  · exact .inr h
  refine .inl fun a ha b hb ↦ ?_
  by_contra hab
  have hv : val a ≠ val b := fun h ↦ hab (val_injective h)
  obtain ⟨n, hn⟩ := exists_cyl_subset (isOpen_compl_singleton (x := val b)) hv
  let N : Set Y := val ⁻¹' cyl n (val a)
  have hN : IsClopen N := (isClopen_cyl _ _).preimage continuous_val
  have h1 : IsClosed (X := W) (E ∩ N) :=
    isClosed_iff.2 (.inr (h.subset inter_subset_left (h.1.inter hN.1)))
  have h2 : IsClosed (X := W) (E \ N) :=
    isClosed_iff.2 (.inr (h.subset sdiff_subset (h.1.inter hN.compl.1)))
  have h3 : E ⊆ (E ∩ N) ∪ (E \ N) := fun x hx ↦ by
    by_cases hxN : x ∈ N
    · exact .inl ⟨hx, hxN⟩
    · exact .inr ⟨hx, hxN⟩
  rcases isPreirreducible_iff_isClosed_union_isClosed.1 hi _ _ h1 h2 h3 with h4 | h4
  · exact hn (h4 hb).2 rfl
  · exact (h4 ha).2 (mem_cyl _ _)

public theorem preirreducible : IsPreirreducible (univ : Set W) := by
  refine isPreirreducible_iff_isClosed_union_isClosed.2 fun E E' hE hE' h ↦ ?_
  rcases isClosed_iff.1 hE with rfl | hE
  · exact .inl Subset.rfl
  rcases isClosed_iff.1 hE' with rfl | hE'
  · exact .inr Subset.rfl
  exact (not_tame_univ (univ_subset_iff.1 h ▸ hE.union hE')).elim

public instance : PreirreducibleSpace W := ⟨preirreducible⟩

private theorem not_t2 : ¬ T2Space W := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne W
  obtain ⟨U, V, hU, hV, ha, hb, hd⟩ := h.t2 hab
  obtain ⟨x, -, hx⟩ := preirreducible U V hU hV ⟨a, trivial, ha⟩ ⟨b, trivial, hb⟩
  exact disjoint_left.1 hd hx.1 hx.2

/-- **TBE-OP-11649.** There is a strongly locally homogeneous T₀ space with periodic
homeomorphisms that is not Hausdorff. -/
public theorem op11649 : FrontierMined.HomeomorphismObstructionRowMUA11649 :=
  ⟨W, inferInstance, inferInstance, inferInstance, inferInstance, not_t2⟩

/-- **TBE-OP-11410.** There is a strongly locally homogeneous space with periodic homeomorphisms
that is not completely regular. -/
public theorem op11410 : FrontierMined.RankedTriple0650 :=
  ⟨W, inferInstance, fun _ ↦ not_t2 inferInstance, inferInstance, inferInstance⟩

/-! ### The sum of two copies -/

private abbrev S := W × Bool

private def comp (i : Bool) : Set S := {x | x.2 = i}

private theorem connected_comp (i : Bool) : IsPreconnected (comp i) := by
  have : comp i = (fun w : W ↦ (w, i)) '' univ := by
    ext ⟨w, j⟩; simp [comp, eq_comm]
  rw [this]
  exact preirreducible.isPreconnected.image _ (by fun_prop)

private theorem snd_eq (h : S ≃ₜ S) {x y : S} (hxy : x.2 = y.2) : (h x).2 = (h y).2 := by
  have h1 : IsPreconnected ((fun z ↦ (h z).2) '' comp x.2) :=
    (connected_comp x.2).image _ (by fun_prop)
  exact h1.subsingleton (mem_image_of_mem _ rfl) (mem_image_of_mem _ hxy.symm)

private instance : HomogeneousSpace S := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨f, hf⟩ := HomogeneousSpace.out x.1 y.1
  exact ⟨f.prodCongr ((Equiv.swap x.2 y.2).toHomeomorphOfDiscrete),
    Prod.ext hf (Equiv.swap_apply_left x.2 y.2)⟩

private theorem not_two_S : ¬ StronglyTwoHomogeneousSpace S := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne W
  obtain ⟨f, h1, h2⟩ := h.out (a, false) (b, false) (a, false) (a, true)
    (by simp [hab]) (by simp)
  have := snd_eq f (x := (a, false)) (y := (b, false)) rfl
  rw [h1, h2] at this
  simp at this

/-- A homeomorphism of the sum that preserves the two copies has finite order. -/
private theorem period_of_preserves (h : S ≃ₜ S) (hp : ∀ x, (h x).2 = x.2) :
    ∃ n, 0 < n ∧ (h : S → S)^[n] = id := by
  have hp' : ∀ x, (h.symm x).2 = x.2 := fun x ↦ by
    rw [← hp (h.symm x), h.apply_symm_apply]
  let r : Bool → W ≃ₜ W := fun i ↦
    { toFun := fun w ↦ (h (w, i)).1
      invFun := fun w ↦ (h.symm (w, i)).1
      left_inv := fun w ↦ by
        have : ((h (w, i)).1, i) = h (w, i) := Prod.ext rfl (hp (w, i)).symm
        change (h.symm ((h (w, i)).1, i)).1 = w
        rw [this, h.symm_apply_apply]
      right_inv := fun w ↦ by
        have : ((h.symm (w, i)).1, i) = h.symm (w, i) := Prod.ext rfl (hp' (w, i)).symm
        change (h ((h.symm (w, i)).1, i)).1 = w
        rw [this, h.apply_symm_apply]
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  have h1 : ∀ i, ∀ w : W, h (w, i) = (r i w, i) := fun i w ↦ Prod.ext rfl (hp (w, i))
  have h2 : ∀ i n, ∀ w : W, (h : S → S)^[n] (w, i) = ((r i : W → W)^[n] w, i) := by
    intro i n
    induction n with
    | zero => intro w; rfl
    | succ n ih => intro w; rw [iterate_succ_apply, h1, ih, iterate_succ_apply]
  choose n hn hn' using fun i ↦ TorsionHomeomorphismGroup.out (r i)
  refine ⟨n true * n false, Nat.mul_pos (hn _) (hn _), funext fun ⟨w, i⟩ ↦ ?_⟩
  rw [h2]
  cases i
  · rw [mul_comm, iterate_mul, hn', iterate_id]; rfl
  · rw [iterate_mul, hn', iterate_id]; rfl

private instance : TorsionHomeomorphismGroup S := by
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨n, hn, hn'⟩ := period_of_preserves (h.trans h) fun x ↦ by
    change (h (h x)).2 = x.2
    by_contra hne
    have h1 : (h x).2 = x.2 ∨ (h (h x)).2 = (h x).2 := by
      cases h2 : (h x).2 <;> cases h3 : (h (h x)).2 <;> cases h4 : x.2 <;> simp_all
    rcases h1 with h1 | h1
    · exact hne ((snd_eq h h1).trans h1)
    · -- the copy containing `h x` is preserved, so its preimage is the same copy
      have h2 : (h (h.symm (h x))).2 = (h (h x)).2 := by rw [h.apply_symm_apply, h1]
      have h3 := snd_eq h.symm (x := h x) (y := h (h x)) h1.symm
      rw [h.symm_apply_apply, h.symm_apply_apply] at h3
      exact hne (h1.trans h3.symm)
  refine ⟨2 * n, by omega, ?_⟩
  rw [iterate_mul]
  exact hn'

private instance : StronglyLocallyHomogeneousSpace S := by
  refine ⟨fun x O hO hx ↦ ?_⟩
  let U : Set W := (fun w ↦ (w, x.2)) ⁻¹' O
  have hU : IsOpen U := hO.preimage (by fun_prop)
  refine ⟨U ×ˢ {x.2}, hU.prod (isOpen_discrete _), ⟨hx, rfl⟩, ?_, ?_⟩
  · rintro ⟨w, i⟩ ⟨h1, rfl⟩; exact h1
  · rintro ⟨a, i⟩ ⟨ha, rfl⟩ ⟨b, j⟩ ⟨hb, hj⟩
    obtain ⟨σ, h1, h2⟩ := exists_swap hU ha hb
    classical
    let f : Bool → W ≃ₜ W := fun j ↦ if j = x.2 then σ else Homeomorph.refl W
    let e : S ≃ₜ S :=
      { toFun := fun z ↦ (f z.2 z.1, z.2)
        invFun := fun z ↦ ((f z.2).symm z.1, z.2)
        left_inv := fun z ↦ by simp
        right_inv := fun z ↦ by simp
        continuous_toFun := by
          refine (continuous_prod_of_discrete_right.2 fun j ↦ (f j).continuous).prodMk
            continuous_snd
        continuous_invFun := by
          refine (continuous_prod_of_discrete_right.2 fun j ↦ (f j).symm.continuous).prodMk
            continuous_snd }
    refine ⟨e, ?_, fun z hz ↦ ?_⟩
    · have hj' : j = x.2 := hj
      subst hj'
      exact Prod.ext (by simp [e, f, h1]) rfl
    · refine Prod.ext ?_ rfl
      change f z.2 z.1 = z.1
      by_cases hz2 : z.2 = x.2
      · simp only [f, hz2, ite_true]
        exact h2 _ fun h ↦ hz ⟨h, hz2⟩
      · simp [f, hz2]

/-- **TBE-OP-11654.** There is a homogeneous and strongly locally homogeneous T₀ space with
periodic homeomorphisms that is not doubly transitive. -/
public theorem op11654 : FrontierMined.HomeomorphismObstructionRowMUA11654 :=
  ⟨S, inferInstance, inferInstance, inferInstance, inferInstance, not_two_S, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.TamePieces
