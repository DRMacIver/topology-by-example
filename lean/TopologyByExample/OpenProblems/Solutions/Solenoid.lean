/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Solutions.TbeOp1153.Criterion
public import Mathlib.Topology.Instances.AddCircle.DenseSubgroup
import Mathlib.GroupTheory.Torsion

/-!
# Prüfer groups are minimizable modulo compact

Dikranjan, He and Peng ask which primes p give a Prüfer group that is
minimizable modulo compact in *Open questions on products of minimal
groups*, QAGT 42 (2024), Question 2.4, p. 83. They conjecture that no
prime works. We find that every prime works.

Let T be the circle and S the universal solenoid, realized as the group
of all homomorphisms ℚ → T with the topology of pointwise convergence.
It is compact as a closed subgroup of a product of circles, and torsion-free
because ℚ is divisible. Evaluation at 1 is a continuous surjection π onto T.

Take any nonzero subgroup P of T. The inverse image H of P under π has
compact kernel and quotient P. To prove H minimal, let N be a nonzero
closed subgroup of S and take x ≠ 0 in N. If π(x) has finite order n,
then nx is a nonzero element of N in the kernel. Otherwise π(N) is a
closed subgroup containing a dense cyclic subgroup, so π(N) = T. Thus
in either case H meets N nontrivially. The minimality criterion applies.

Finally take P to consist of the points killed by powers of p. We check
the defining properties of the Prüfer group, including divisibility
and the exact number of points killed by p.

This proof was developed with OpenAI Codex under the direction of Evgenii Pavlov.
-/

open Set Function Topology TopologicalSpace Cardinal
open scoped Cardinal
namespace TopologyByExample.OpenProblems.Solutions.Solenoid
open QagtPartQ3 TbeOp1153
noncomputable section

local notation "T" => AddCircle (1 : ℝ)

private abbrev P (p : ℕ) := AddCommGroup.primaryComponent T p

private theorem div_prime (p q : ℕ) (hp : p.Prime) (hq : q.Prime) (x : P p) :
    ∃ y : P p, q • y = x := by
  obtain ⟨k, hk⟩ := AddCommGroup.mem_primaryComponent.mp x.property
  by_cases he : p = q
  · subst q
    obtain ⟨a, ha⟩ := QuotientAddGroup.mk_surjective x.val
    let b : T := ↑(a / (p : ℝ))
    have hb : p • b = x.val := by
      rw [show b = ↑(a / (p : ℝ)) by rfl, ← AddCircle.coe_nsmul, nsmul_eq_mul,
        mul_div_cancel₀ _ (Nat.cast_ne_zero.mpr hp.ne_zero)]
      exact ha
    refine ⟨⟨b, AddCommGroup.mem_primaryComponent.mpr ⟨k+1, ?_⟩⟩, Subtype.ext hb⟩
    rw [pow_succ, mul_smul, hb, hk]
  · have hc := (Nat.coprime_primes hq hp).mpr (Ne.symm he) |>.pow_right k
    have e := congrArg (fun n : ℤ => n • x) (Nat.gcd_eq_gcd_ab q (p^k))
    have h : (p^k) • x = 0 := Subtype.ext hk
    rw [hc.gcd_eq_one, Nat.cast_one, one_smul, add_smul, mul_smul,
      mul_comm (↑(p^k) : ℤ), mul_smul, natCast_zsmul, natCast_zsmul, h, smul_zero, add_zero] at e
    exact ⟨_, e.symm⟩

private theorem divisible (p : ℕ) (hp : p.Prime) (n : ℕ) (hn : 0 < n)
    (x : P p) : ∃ y : P p, n • y = x := by
  induction n using Nat.recOnMul generalizing x with
  | zero => omega
  | one => exact ⟨x, one_smul _ _⟩
  | prime q hq => exact div_prime _ _ hp hq x
  | mul a b ha hb =>
    have ha' : 0 < a := Nat.pos_of_mul_pos_right hn
    have hb' : 0 < b := Nat.pos_of_mul_pos_left hn
    obtain ⟨y, hy⟩ := ha ha' x
    obtain ⟨z, hz⟩ := hb hb' y
    exact ⟨z, by rw [mul_smul, hz, hy]⟩

private theorem torsion_card (p : ℕ) (hp : p.Prime) :
    #{x : P p | p • x = 0} = (p : Cardinal) := by
  let a : T := ↑((1 : ℝ) / p)
  have ho : addOrderOf a = p := AddCircle.addOrderOf_period_div hp.pos
  have ha : p • a = 0 := by rw [← ho]; exact addOrderOf_nsmul_eq_zero _
  have h (n : ℕ) : p • (n • a) = 0 := by rw [smul_comm, ha, smul_zero]
  let f (n : Fin p) : {x : P p | p • x = 0} :=
    ⟨⟨n.val • a, AddCommGroup.mem_primaryComponent.mpr ⟨1, by rw [pow_one, h]⟩⟩,
      Subtype.ext (h n)⟩
  have hi : Injective f := by
    intro n m he
    apply Fin.ext
    exact nsmul_injOn_Iio_addOrderOf (x := a)
      (show n.val < addOrderOf a by rw [ho]; exact n.isLt)
      (show m.val < addOrderOf a by rw [ho]; exact m.isLt)
      (congrArg (fun z => z.val.val) he)
  have hs : Surjective f := by
    rintro ⟨x, hx⟩
    obtain ⟨m, hm, he⟩ := (AddCircle.nsmul_eq_zero_iff (u := x.val) hp.pos).mp
      (congrArg Subtype.val hx)
    rw [AddCircle.natCast_div_mul_eq_nsmul] at he
    exact ⟨⟨m, hm⟩, Subtype.ext (Subtype.ext he)⟩
  exact (Cardinal.mk_congr (Equiv.ofBijective f ⟨hi, hs⟩)).symm.trans (mk_fin p)

private theorem is_prufer (p : ℕ) (hp : p.Prime) : IsPruferGroup p (Multiplicative (P p)) := by
  refine ⟨⟨hp.one_lt, fun _ _ => hp.dvd_mul.mp⟩, ?_, ?_, torsion_card p hp⟩
  · intro x
    obtain ⟨k, hk⟩ := AddCommGroup.mem_primaryComponent.mp x.toAdd.property
    exact ⟨k, Subtype.ext hk⟩
  · exact fun x n hn => divisible p hp n hn x.toAdd

private def coeHom : (ℚ →+ T) →+ (ℚ → T) where
  toFun := DFunLike.coe
  map_zero' := rfl
  map_add' _ _ := rfl

private abbrev S := coeHom.range

private instance : CompactSpace S :=
  isCompact_iff_compactSpace.mp (AddMonoidHom.isClosed_range_coe ℚ T).isCompact

private def π : S →+ T where
  toFun f := f.val 1
  map_zero' := rfl
  map_add' _ _ := rfl

private lemma pi_cont : Continuous π :=
  (continuous_apply (A := fun _ : ℚ => T) 1).comp continuous_subtypeVal

private lemma pi_surj : Surjective π := by
  intro y
  obtain ⟨a, rfl⟩ := QuotientAddGroup.mk_surjective y
  let f : ℚ →+ T :=
    { toFun := fun r => ↑((r : ℝ) * a)
      map_zero' := by simp
      map_add' := by intros; simp [add_mul] }
  refine ⟨⟨_, f, rfl⟩, ?_⟩
  change (↑(((1 : ℚ) : ℝ) * a) : T) = (↑a : T)
  simp

private lemma torsion_free (x : S) (n : ℕ) (hn : n ≠ 0) (he : n • x = 0) : x = 0 := by
  obtain ⟨y, f, rfl⟩ := x
  apply Subtype.ext
  funext r
  have h := congrArg (fun t : S => t.val (r / n)) he
  change n • f (r / n) = 0 at h
  rw [← map_nsmul, nsmul_eq_mul, mul_div_cancel₀ _ (Nat.cast_ne_zero.mpr hn)] at h
  exact h

private lemma hits (P : AddSubgroup T) (a : T) (ha : a ∈ P) (ha' : a ≠ 0)
    (N : AddSubgroup S) (hc : IsClosed (N : Set S)) (hn : N ≠ ⊥) :
    ∃ y ∈ N, y ≠ 0 ∧ π y ∈ P := by
  obtain ⟨⟨x, hx⟩, hx0⟩ := AddSubgroup.ne_bot_iff_exists_ne_zero.mp hn
  have hx' : x ≠ 0 := fun h => hx0 (Subtype.ext h)
  by_cases ho : addOrderOf (π x) = 0
  · have hd := AddCircle.denseRange_zsmul_iff.mpr ho
    have hmem : a ∈ π '' (N : Set S) := by
      apply ((hc.isCompact.image pi_cont).isClosed).closure_subset
      apply closure_mono _ (hd a)
      rintro _ ⟨k, rfl⟩
      exact ⟨k • x, N.zsmul_mem hx k, map_zsmul π k x⟩
    obtain ⟨y, hy, rfl⟩ := hmem
    exact ⟨y, hy, fun he => ha' (he ▸ map_zero π), ha⟩
  · refine ⟨_, N.nsmul_mem hx (addOrderOf (π x)), fun he => hx' (torsion_free x _ ho he), ?_⟩
    rw [map_nsmul, addOrderOf_nsmul_eq_zero]
    exact P.zero_mem

private theorem minimal_lift (P : AddSubgroup T) (a : T) (ha : a ∈ P) (ha' : a ≠ 0) :
    IsMinimalGroup (Multiplicative (P.comap π)) := by
  let H := P.comap π
  have he : IsEmbedding (AddMonoidHom.toMultiplicative H.subtype) :=
    IsEmbedding.subtypeVal (p := fun x => x ∈ H)
  have : T2Space (Multiplicative S) := inferInstanceAs (T2Space S)
  apply isMinimalGroup_of_forall_closedSubgroup _ he.toIsInducing he.injective
  intro N hc hn
  let N' : AddSubgroup S := AddSubgroup.toSubgroup.symm N
  have hn' : N' ≠ ⊥ := fun heq => hn (by simpa [N'] using congrArg AddSubgroup.toSubgroup heq)
  obtain ⟨x, hx, hx', hπ⟩ := hits P a ha ha' N' hc hn'
  exact ⟨Multiplicative.ofAdd (⟨x, hπ⟩ : H), fun h => hx'
    (congrArg (fun z : Multiplicative H => z.toAdd.val) h), hx⟩

/-- Every nonzero abstract subgroup of the circle is minimizable modulo compact. -/
public theorem circle_subgroup (P : AddSubgroup (AddCircle (1 : ℝ))) (hn : P ≠ ⊥) :
    IsMinimizableModuloCompact (Multiplicative P) := by
  obtain ⟨⟨a, ha⟩, ha0⟩ := AddSubgroup.ne_bot_iff_exists_ne_zero.mp hn
  have ha' : a ≠ 0 := fun h => ha0 (Subtype.ext h)
  let H := P.comap π
  let g : H →+ P := (π.comp H.subtype).codRestrict P fun y => y.property
  have hs : Surjective g := by
    intro y
    obtain ⟨x, hx⟩ := pi_surj y.val
    exact ⟨⟨x, show π x ∈ P by rw [hx]; exact y.property⟩, Subtype.ext hx⟩
  have hc : IsCompact (g.ker : Set H) := by
    rw [IsEmbedding.subtypeVal.isCompact_iff]
    have he : Subtype.val '' (g.ker : Set H) = {x : S | π x = 0} := by
      ext x
      constructor
      · rintro ⟨y, hy, rfl⟩
        exact congrArg Subtype.val (show g y = 0 from hy)
      · intro hx
        have hx' : π x = 0 := hx
        exact ⟨⟨x, show π x ∈ P by rw [hx']; exact P.zero_mem⟩, Subtype.ext hx', rfl⟩
    rw [he]
    exact (isClosed_eq pi_cont continuous_const).isCompact
  exact ⟨Multiplicative H, inferInstance, inferInstance, AddSubgroup.toSubgroup g.ker,
    AddMonoidHom.toMultiplicative g, minimal_lift _ a ha ha', hc, hs, fun _ => Iff.rfl⟩

/-- Every prime works in Question 2.4. -/
public theorem all_primes (p : ℕ) (hp : Nat.Prime p) :
    ∃ (G : Type) (_ : CommGroup G), IsPruferGroup p G ∧ IsMinimizableModuloCompact G := by
  let a : T := ↑((1 : ℝ) / p)
  have ho : addOrderOf a = p := AddCircle.addOrderOf_period_div hp.pos
  have ha : a ∈ P p := by
    refine AddCommGroup.mem_primaryComponent.mpr ⟨1, ?_⟩
    rw [pow_one, ← ho, addOrderOf_nsmul_eq_zero]
  have ha' : a ≠ 0 := by
    intro he
    rw [he, addOrderOf_zero] at ho
    exact hp.ne_one ho.symm
  have hn : P p ≠ ⊥ := by
    intro h
    rw [h] at ha
    exact ha' ha
  exact ⟨Multiplicative (P p), inferInstance, is_prufer p hp, circle_subgroup _ hn⟩

/-- In particular, there exists a minimizable modulo compact Prüfer group. -/
public theorem op1165 : DikranjanHePengPruferGroupMinimizableModCompact :=
  ⟨2, all_primes _ Nat.prime_two⟩

end
end TopologyByExample.OpenProblems.Solutions.Solenoid
