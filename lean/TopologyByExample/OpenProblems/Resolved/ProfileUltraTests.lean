/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.OpenProblems.Resolved.ProfileUltraBlocks
import TopologyByExample.OpenProblems.Resolved.ProfileUltraLimits
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A Boolean group of tests on subsets of the natural numbers

Take the finitely additive tests with the thinning property, and require
trivial values on all sufficiently late tails. Principal evaluations
belong to the group. Evaluations at free ultrafilters do not belong,
but every quotient of two such evaluations belongs.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.UltraWords


noncomputable section

abbrev C := Multiplicative (ZMod 2)
abbrev K := Set ℕ → C

def sign : C := Multiplicative.ofAdd 1

theorem sign_ne : sign ≠ 1 := fun h =>
  one_ne_zero (show (1 : ZMod 2) = 0 from congrArg Multiplicative.toAdd h)

def atom (p : Ultrafilter ℕ) : K := by
  classical
  exact fun A => if A ∈ p then sign else 1

theorem atom_mem {p : Ultrafilter ℕ} {A : Set ℕ} (h : A ∈ p) : atom p A = sign :=
  ite_eq_left h

theorem atom_not {p : Ultrafilter ℕ} {A : Set ℕ} (h : A ∉ p) : atom p A = 1 :=
  ite_eq_right h

theorem atom_add (p : Ultrafilter ℕ) (A B : Set ℕ) (hd : Disjoint A B) :
    atom p (A ∪ B) = atom p A * atom p B := by
  by_cases ha : A ∈ p
  · have hb : B ∉ p := fun h => (Filter.nonempty_of_mem (inter_mem ha h)).elim fun _ hx =>
      disjoint_left.mp hd hx.1 hx.2
    rw [atom_mem ha, atom_not hb, atom_mem (Ultrafilter.union_mem_iff.mpr (Or.inl ha)), mul_one]
  by_cases hb : B ∈ p
  · rw [atom_not ha, atom_mem hb, atom_mem (Ultrafilter.union_mem_iff.mpr (Or.inr hb)), one_mul]
  rw [atom_not ha, atom_not hb, atom_not (fun e => (Ultrafilter.union_mem_iff.mp e).elim ha hb),
    mul_one]

theorem atom_thins (p : Ultrafilter ℕ) : Thins (atom p) := by
  intro D hd I hi
  let a := hi.natEmbedding _
  let u (r n : ℕ) := (a (2*n+r)).val
  have hu (r : ℕ) : Injective (u r) := by
    intro m n he
    have h : 2*m+r = 2*n+r := a.injective (Subtype.ext he)
    omega
  have hsub (r : ℕ) : range (u r) ⊆ I := by
    rintro _ ⟨n, rfl⟩
    exact (a _).property
  let U (r : ℕ) := ⋃ i ∈ range (u r), D i
  have hdis : Disjoint (U 0) (U 1) := by
    apply disjoint_left.mpr
    intro x hx hy
    obtain ⟨i, ⟨m, rfl⟩, hx⟩ := mem_iUnion₂.mp hx
    obtain ⟨j, ⟨n, rfl⟩, hy⟩ := mem_iUnion₂.mp hy
    have h : u 0 m ≠ u 1 n := fun e => by
      have h : 2*m+0 = 2*n+1 := a.injective (Subtype.ext e)
      omega
    exact disjoint_left.mp (hd h) hx hy
  obtain ⟨r, hr⟩ : ∃ r, U r ∉ p := by
    by_contra! h
    obtain ⟨x, hx, hy⟩ := Filter.nonempty_of_mem (inter_mem (h 0) (h 1))
    exact disjoint_left.mp hdis hx hy
  exact ⟨_, hsub r, infinite_range_of_injective (hu r), fun _ h =>
    atom_not fun e => hr (mem_of_superset e h)⟩

def tests : Subgroup K where
  carrier := {f | (∀ A B, Disjoint A B → f (A ∪ B) = f A * f B) ∧ Thins f}
  one_mem' := ⟨fun _ _ _ => (one_mul _).symm, fun _ _ I h => ⟨I, Subset.rfl, h, fun _ _ => rfl⟩⟩
  mul_mem' := by
    rintro f g ⟨hf, hs⟩ ⟨hg, ht⟩
    constructor
    · intro A B hd
      simp only [Pi.mul_apply, hf _ _ hd, hg _ _ hd]
      ac_rfl
    intro D hd I hi
    obtain ⟨J, hj, hj', hz⟩ := hs D hd I hi
    obtain ⟨Y, hy, hy', hw⟩ := ht D hd J hj'
    refine ⟨Y, hy.trans hj, hy', fun A ha => ?_⟩
    have sub : A ⊆ ⋃ i ∈ J, D i := ha.trans <| iUnion₂_mono' fun i h => ⟨i, hy h, Subset.rfl⟩
    simp [hz A sub, hw A ha]
  inv_mem' := by
    rintro f ⟨hf, hs⟩
    constructor
    · intro A B hd
      simp [hf A B hd, mul_comm]
    intro D hd I hi
    obtain ⟨J, hj, hj', hz⟩ := hs D hd I hi
    exact ⟨J, hj, hj', fun A ha => by simp [hz A ha]⟩

def grp : Subgroup K where
  carrier := {f | f ∈ tests ∧ ∀ᶠ n in atTop, f (Ici n) = 1}
  one_mem' := ⟨tests.one_mem, Eventually.of_forall fun _ => rfl⟩
  mul_mem' := by
    rintro f g ⟨hf, hs⟩ ⟨hg, ht⟩
    exact ⟨tests.mul_mem hf hg, (hs.and ht).mono fun _ h => by simp [h.1, h.2]⟩
  inv_mem' := by
    rintro f ⟨hf, hs⟩
    exact ⟨tests.inv_mem hf, hs.mono fun _ h => by simp [h]⟩

def seq (n : ℕ) : grp :=
  ⟨atom (pure n), ⟨atom_add _, atom_thins _⟩, (eventually_gt_atTop n).mono
    fun _ hn => atom_not fun e => hn.not_ge (Ultrafilter.mem_pure.mp e)⟩

theorem atom_lim (p : Ultrafilter ℕ) : Tendsto (grp.subtype ∘ seq) p (𝓝 (atom p)) := by
  apply tendsto_pi_nhds.mpr
  intro A
  apply tendsto_nhds_of_eventually_eq
  change ∀ᶠ n in (p : Filter ℕ), atom (pure n) A = atom p A
  by_cases h : A ∈ p
  · rw [atom_mem h]
    exact (show ∀ᶠ n in (p : Filter ℕ), n ∈ A from h).mono fun _ hn =>
      atom_mem (Ultrafilter.mem_pure.mpr hn)
  · rw [atom_not h]
    exact (show ∀ᶠ n in (p : Filter ℕ), n ∉ A from
      Ultrafilter.compl_mem_iff_notMem.mpr h).mono fun _ hn =>
        atom_not (fun e => hn (Ultrafilter.mem_pure.mp e))

theorem atom_free (p : Ultrafilter ℕ) (hp : (p : Filter ℕ) ≤ atTop) (n : ℕ) :
    atom p (Ici n) = sign := atom_mem (hp (Ici_mem_atTop n))

theorem atom_out (p : Ultrafilter ℕ) (hp : (p : Filter ℕ) ≤ atTop) :
    atom p ∉ range grp.subtype := by
  rintro ⟨x, hx⟩
  obtain ⟨n, hn⟩ := x.property.2.exists
  change x.val = atom p at hx
  exact sign_ne ((atom_free p hp n).symm.trans ((congrFun hx _).symm.trans hn))

theorem diff_in (p q : Ultrafilter ℕ) (hp : (p : Filter ℕ) ≤ atTop)
    (hq : (q : Filter ℕ) ≤ atTop) : atom p * (atom q)⁻¹ ∈ range grp.subtype := by
  refine ⟨⟨_, tests.mul_mem (show atom p ∈ tests from ⟨atom_add _, atom_thins _⟩)
    (tests.inv_mem (show atom q ∈ tests from ⟨atom_add _, atom_thins _⟩)), ?_⟩, rfl⟩
  exact Eventually.of_forall fun n => by simp [atom_free p hp, atom_free q hq]

theorem trivial (s : ℕ → grp) (hs : Tendsto s atTop (𝓝 1)) :
    ∀ᶠ n in atTop, s n = 1 := by
  let f (n) := (s n).val
  have hc (A) : ∀ᶠ n in atTop, f n A = 1 := by
    have h : Tendsto (fun n => f n A) atTop (𝓝 (1 : C)) :=
      (tendsto_pi_nhds.mp ((continuous_subtypeVal.tendsto _).comp hs)) A
    rwa [nhds_discrete, tendsto_pure] at h
  exact (rigid (f := f) (fun n => (s n).property.1.1) hc
    (fun n => (s n).property.1.2)).mono fun _ h => Subtype.ext h

theorem no_seq : ¬ HasNontrivialConvergentSequence grp := by
  intro h
  obtain ⟨s, x, hi, hs⟩ := h.out
  have ht : Tendsto (fun n => s n * x⁻¹) atTop (𝓝 1) := by
    simpa using hs.mul (tendsto_const_nhds (x := x⁻¹))
  obtain ⟨n, hn⟩ := eventually_atTop.mp (trivial _ ht)
  exact Nat.succ_ne_self n (hi ((mul_inv_eq_one.mp (hn _ (Nat.le_succ n))).trans
    (mul_inv_eq_one.mp (hn _ le_rfl)).symm))

/-- A precompact sequentially complete abelian group without nontrivial
convergent sequences that admits no closed group embedding into a product
of countably compact Hausdorff groups. -/
public theorem counterexample :
    ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
      IsPrecompactGroup G ∧ T2Space G ∧ ¬ HasNontrivialConvergentSequence G ∧
      ArhangelskiiTkachenkoGroups2.IsSeqCompleteGroup G ∧
      ∀ (ι : Type) (H : ι → Type) [∀ i, Group (H i)] [∀ i, TopologicalSpace (H i)]
        (φ : G →* (∀ i, H i)),
        (∀ i, IsTopologicalGroup (H i) ∧ T2Space (H i) ∧ CountablyCompactSpace (H i)) →
        ¬ IsClosedEmbedding φ := by
  refine ⟨grp, inferInstance, inferInstance, precompact grp, inferInstance, no_seq,
    complete trivial, ?_⟩
  intro ι H g t φ hh he
  let p : Ultrafilter ℕ := Ultrafilter.of atTop
  have hp : (p : Filter ℕ) ≤ atTop := Ultrafilter.of_le _
  exact obstruction grp.subtype IsEmbedding.subtypeVal seq p (atom p) (atom_lim p)
    (atom_out p hp) (fun q hq => ⟨atom q, atom_lim q, diff_in p q hp hq⟩) H φ hh he

open ArhangelskiiTkachenkoGroups2

/-- Sequential completeness does not suffice in TBE-OP-1140. -/
public theorem op1140 : ¬ PrecompactAbelianSeqCompleteIffClosedInProductCountablyCompact := by
  intro h
  obtain ⟨G, _, _, hp, ht, _, hs, hn⟩ := counterexample
  obtain ⟨ι, H, _, _, φ, hh, he⟩ := (h G hp ht).mp hs
  exact hn ι H φ hh he

/-- The negative answer to TBE-OP-1525, for abelian factors. -/
public theorem op1525 : ¬ PrecompactAbelianNoConvSeqClosedInProductCountablyCompact := by
  intro h
  obtain ⟨G, _, _, hp, ht, hs, _, hn⟩ := counterexample
  obtain ⟨ι, H, _, _, φ, hh, he⟩ := h G hp ht hs
  exact hn ι H φ hh he

/-- The negative answer to TBE-OP-1526, for arbitrary factors. -/
public theorem op1526 : ¬ PrecompactNoConvSeqClosedInProductCountablyCompact := by
  intro h
  obtain ⟨G, _, _, hp, ht, hs, _, hn⟩ := counterexample
  obtain ⟨ι, H, _, _, φ, hh, he⟩ := h G hp ht hs
  exact hn ι H φ hh he

assert_standard_axioms op1140
assert_standard_axioms op1525
assert_standard_axioms op1526

end

end TopologyByExample.OpenProblems.Resolved.UltraWords
