/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Internal
public import TopologyByExample.Forcing.FarRelationRows.Joint
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.Layer008
import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Sacks.Luzin
import TopologyByExample.Forcing.SequentialModels.FreeTransfer
import TopologyByExample.Wip.FarRelationRows6.CollapseStructure
import all TopologyByExample.Forcing.PowerCollapse.Sequences

/-!
# Sequentially compact families of ultrafilters, after a collapse

Suppose that `𝔠 = ℵ₂` and that every sequentially compact family of ultrafilters gives all points of
the compact space described by a relation of being far, unless this relation has a free sequence of
length `ω₁`. Collapse a set to `ω₂` by partial functions of size at most `ℵ₁`. Then the same is true
in the extension.

Let the relation `R`, the family `F` and the ultrafilter `z` of the extension be a counterexample.
They may be new. We code them by one set `U`, together with all pairs of a sequence of indices and
a convergent subsequence with its limit. That `U` codes a counterexample is expressed by `ℵ₂`
requirements, and each of them is ensured by countably many facts about `U`. In the ground model a
set which satisfies all requirements describes a counterexample there, and its relation has a free
sequence, which needs only `ℵ₁` facts. By reflection below the collapse the relation `R` has a free
sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The code of the fact that `A` and `B` are far. -/
private noncomputable abbrev rel (A B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (zfNat 0) (ZFSet.pair A B)

/-- The code of the fact that `A` belongs to the ultrafilter with the index `y`. -/
private noncomputable abbrev fam (y A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (zfNat 1) (ZFSet.pair y A)

/-- The code of the fact that the ultrafilter with the index `x` contains the number `n`. -/
private noncomputable abbrev fix (n x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (zfNat 2) (ZFSet.pair n x)

/-- The code of the fact that the sequence `s` converges along `b` to the point with index `x`. -/
private noncomputable abbrev lim (s b x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (zfNat 3) (ZFSet.pair s (ZFSet.pair b x))

/-! ### The requirements -/

/-- The set `p` of positive facts and the set `q` of negative facts describe a relation of being
far, as far as the sets `A`, `A'` and `B` are concerned. -/
private def FarReq (P A A' B p q : ZFSet.{u}) : Prop :=
  (rel A B ∈ q ∨ rel B A ∈ p) ∧ (rel A B ∈ q ∨ ∀ n ∈ A, n ∉ B) ∧
    (A ⊆ A' → rel A' B ∈ q ∨ rel A B ∈ p) ∧
    (rel A B ∈ q ∨ rel A' B ∈ q ∨ ∃ C ∈ P, (∀ n ∈ ZFSet.omega.{u}, n ∈ C ↔ n ∈ A ∨ n ∈ A') ∧
      rel C B ∈ p) ∧
    (rel A B ∈ q ∨ ∃ C ∈ P, rel A C ∈ p ∧ ∃ D ∈ P, (∀ n ∈ ZFSet.omega.{u}, n ∈ D ↔ n ∉ C) ∧
      rel D B ∈ p)

/-- The facts describe an ultrafilter with the index `y`, as far as the sets `A` and `A'` are
concerned. -/
private def UltraReq (P y A A' p q : ZFSet.{u}) : Prop :=
  (A ⊆ A' → fam y A ∈ q ∨ fam y A' ∈ p) ∧
    (fam y A ∈ q ∨ fam y A' ∈ q ∨ ∃ C ∈ P, (∀ n ∈ ZFSet.omega.{u}, n ∈ C ↔ n ∈ A ∧ n ∈ A') ∧
      fam y C ∈ p) ∧
    ∃ C ∈ P, (∀ n ∈ ZFSet.omega.{u}, n ∈ C ↔ n ∉ A) ∧
      ((fam y A ∈ p ∧ fam y C ∈ q) ∨ (fam y A ∈ q ∧ fam y C ∈ p))

/-- The ultrafilter with the index `y` is not the point given by the index `P`, and the facts
about numbers and convergent sequences are as they should be. -/
private def PointReq (P s y b n A B p q : ZFSet.{u}) : Prop :=
  (∃ C ∈ P, ∃ D ∈ P, rel C D ∈ p ∧ fam P C ∈ p ∧ fam y D ∈ p) ∧
    (n ∈ ZFSet.omega.{u} → ∃ x ∈ P, fix n x ∈ p) ∧
    (fix n y ∈ q ∨ (n ∈ A → rel A B ∈ q ∨ fam y B ∈ q)) ∧
    (∃ c ∈ P, (∀ k ∈ ZFSet.omega.{u}, ∃ m ∈ c, k ∈ m) ∧ ∃ x ∈ P, lim s c x ∈ p) ∧
    (lim s b y ∈ q ∨ rel A B ∈ q ∨ fam y A ∈ q ∨ ∃ k ∈ ZFSet.omega.{u}, ∀ m ∈ b, k ∈ m →
      ∀ t ∈ P, (∀ l ∈ ZFSet.omega.{u}, l ∈ t ↔ ZFSet.pair m l ∈ s) → fam t B ∈ q)

section Ground

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set of all subsets of `ω`. -/
private noncomputable abbrev Sets (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  powersetIn M ZFSet.omega

/-- The set of all sequences of indices. -/
private noncomputable abbrev Seqs (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  powersetIn M (ZFSet.prod ZFSet.omega ZFSet.omega)

/-- The indices: all subsets of `ω`, and one more for the ultrafilter which is not a point. -/
private noncomputable abbrev Inds (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  insert (Sets M) (Sets M)

/-- The set of all codes of facts. -/
private noncomputable abbrev Facts (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.prod ZFSet.omega (ZFSet.prod (Inds M) (Sets M) ∪
    ZFSet.prod (Seqs M) (ZFSet.prod (Sets M) (Sets M)))

/-- The set of all requirements. -/
private noncomputable abbrev Reqs (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.prod (ZFSet.prod (Seqs M) (Inds M))
    (ZFSet.prod (ZFSet.prod (Sets M) (Sets M)) (ZFSet.prod (Sets M) (Sets M)))

/-- The facts satisfy the requirement `i`. -/
private def Req (P Q S i p q : ZFSet.{u}) : Prop :=
  ∀ s ∈ S, ∀ y ∈ Q, ∀ b ∈ P, ∀ A' ∈ P, ∀ A ∈ P, ∀ B ∈ P,
    i = ZFSet.pair (ZFSet.pair s y) (ZFSet.pair (ZFSet.pair b A') (ZFSet.pair A B)) →
      FarReq P A A' B p q ∧ UltraReq P y A A' p q ∧ (y ∈ P → PointReq P s y b A' A B p q)

private theorem nat_mem (n : ℕ) : zfNat.{u} n ∈ M := trans (M := M) omega_mem (zfNat_mem_omega n)

private theorem sets_mem : Sets M ∈ M := powersetIn_mem omega_mem

private theorem seqs_mem : Seqs M ∈ M := powersetIn_mem (prod_mem omega_mem omega_mem)

private theorem inds_mem : Inds M ∈ M := insert_mem sets_mem sets_mem

private theorem facts_mem : Facts M ∈ M := prod_mem omega_mem
  (union_mem (prod_mem inds_mem sets_mem) (prod_mem seqs_mem (prod_mem sets_mem sets_mem)))

private theorem reqs_mem : Reqs M ∈ M := prod_mem (prod_mem seqs_mem inds_mem)
  (prod_mem (prod_mem sets_mem sets_mem) (prod_mem sets_mem sets_mem))

private theorem ind_of_set {A : ZFSet.{u}} (hA : A ∈ Sets M) : A ∈ Inds M :=
  ZFSet.mem_insert_iff.mpr (.inr hA)

private theorem ind_self : Sets M ∈ Inds M := ZFSet.mem_insert_iff.mpr (.inl rfl)

private theorem fact_mem (n : ℕ) {y A : ZFSet.{u}} (hy : y ∈ Inds M) (hA : A ∈ Sets M) :
    ZFSet.pair (zfNat n) (ZFSet.pair y A) ∈ Facts M :=
  ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n,
    ZFSet.mem_union.mpr (.inl (ZFSet.pair_mem_prod.mpr ⟨hy, hA⟩))⟩

private theorem lim_mem {s b x : ZFSet.{u}} (hs : s ∈ Seqs M) (hb : b ∈ Sets M) (hx : x ∈ Sets M) :
    lim s b x ∈ Facts M :=
  ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 3, ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr
    ⟨hs, ZFSet.pair_mem_prod.mpr ⟨hb, hx⟩⟩))⟩

private theorem mem_of_mem_sets {A x : ZFSet.{u}} (hA : A ∈ Sets M) (hx : x ∈ A) :
    x ∈ ZFSet.omega := ((mem_powersetIn omega_mem).mp hA).2 hx

private theorem ext_sets {A B : ZFSet.{u}} (hA : A ∈ Sets M) (hB : B ∈ Sets M)
    (h : ∀ n ∈ ZFSet.omega, n ∈ A ↔ n ∈ B) : A = B :=
  ZFSet.ext fun n ↦ ⟨fun hn ↦ (h n (mem_of_mem_sets hA hn)).mp hn, fun hn ↦
    (h n (mem_of_mem_sets hB hn)).mpr hn⟩

private theorem omega_mem_sets : ZFSet.omega ∈ Sets M :=
  (mem_powersetIn omega_mem).mpr ⟨omega_mem, fun _ h ↦ h⟩

private theorem num_mem_sets {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : n ∈ Sets M :=
  (mem_powersetIn omega_mem).mpr ⟨trans (M := M) omega_mem hn,
    isOrdinal_omega.isTransitive _ hn⟩

private theorem req_def : Definable3 M (Req (Sets M) (Inds M) (Seqs M)) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hP := sets_mem (M := M)
  have hQ := inds_mem (M := M)
  have hS := seqs_mem (M := M)
  have n0 := nat_mem (M := M) 0
  have n1 := nat_mem (M := M) 1
  have n2 := nat_mem (M := M) 2
  have n3 := nat_mem (M := M) 3
  unfold Req FarReq UltraReq PointReq
  zfdef

/-- In a model of `𝔠 = ℵ₂` there are at most `ℵ₂` requirements. -/
private theorem reqs_le (hc : ContinuumEqAleph2In M) : HasInjectionIn M (Reqs M) (aleph2In M) := by
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have h2c : IsCardinalIn M (aleph2In M) := isCardinalIn_aleph2In
  have hω2 : ZFSet.omega ⊆ aleph2In M := omega_subset_alephNatIn 2
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hP := sets_mem (M := M)
  have hS := seqs_mem (M := M)
  have hS2 : HasInjectionIn M (Seqs M) (aleph2In M) :=
    hasInjectionIn_trans hS hP h2 (hasInjectionIn_powersetIn_of_hasInjectionIn (prod_mem hw hw) hw
      hasInjectionIn_omega_prod_omega) hc.2
  have hQ2 : HasInjectionIn M (Inds M) (aleph2In M) := by
    rw [show Inds M = {Sets M} ∪ Sets M from ZFSet.insert_eq _ _]
    exact hasInjectionIn_union_of_card h2 h2c hω2 (singleton_mem hP) hP
      (hasInjectionIn_trans (singleton_mem hP) hw h2 (isCountableIn_singleton hP)
        (hasInjectionIn_of_subset hw hω2)) hc.2
  exact hasInjectionIn_prod_of_bounds h2 h2c hω2 (prod_mem hS inds_mem)
    (prod_mem (prod_mem hP hP) (prod_mem hP hP))
    (hasInjectionIn_prod_of_bounds h2 h2c hω2 hS inds_mem hS2 hQ2)
    (hasInjectionIn_prod_of_bounds h2 h2c hω2 (prod_mem hP hP) (prod_mem hP hP)
      (hasInjectionIn_prod_of_bounds h2 h2c hω2 hP hP hc.2 hc.2)
      (hasInjectionIn_prod_of_bounds h2 h2c hω2 hP hP hc.2 hc.2))

/-- The set `Y` contains the facts which a free sequence needs. -/
private def Good (M : Set ZFSet.{u}) [TransitiveModel M] (Y : ZFSet.{u}) : Prop :=
  ∃ A ∈ funsIn M (aleph1In M) (Sets M), ∃ B ∈ funsIn M (aleph1In M) (Sets M),
    (∀ ξ ∈ aleph1In M, ∀ a ∈ Sets M, ∀ b ∈ Sets M, ZFSet.pair ξ a ∈ A → ZFSet.pair ξ b ∈ B →
      rel a b ∈ Y) ∧
    ∀ η ∈ aleph1In M, ∀ s ∈ M, ∀ t ∈ M, (s ⊆ aleph1In M ∧ ∃ n ∈ ZFSet.omega.{u},
      HasInjectionIn M s n) → (t ⊆ aleph1In M ∧ ∃ n ∈ ZFSet.omega.{u}, HasInjectionIn M t n) →
        (∀ ξ ∈ s, ξ ⊆ η) → (∀ ξ ∈ t, η ∈ ξ) →
          ∃ n ∈ ZFSet.omega.{u}, (∀ ξ ∈ s, ∃ b ∈ Sets M, ZFSet.pair ξ b ∈ B ∧ n ∈ b) ∧
            ∀ ξ ∈ t, ∃ a ∈ Sets M, ZFSet.pair ξ a ∈ A ∧ n ∈ a

private theorem good_def : Definable1 M (Good M) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hP := sets_mem (M := M)
  have hF := funsIn_mem h1 hP
  have hi := definable2_hasInjectionIn (N := M)
  have n0 := nat_mem (M := M) 0
  unfold Good
  zfdef [hi]

/-- Sets of facts in the ground model which satisfy all requirements describe a relation with a
free sequence, and this needs few facts. -/
private theorem exists_facts (h : SeqCompactPointsFullIn M) {p q : ZFSet.{u}}
    (hp : p ∈ M) (hpq : ∀ e ∈ p, e ∉ q) (hr : ∀ i ∈ Reqs M, Req (Sets M) (Inds M) (Seqs M) i p q) :
    ∃ Y ∈ M, Y ⊆ p ∧ HasInjectionIn M Y (aleph1In M) ∧ Good M Y := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hP := sets_mem (M := M)
  have hPP := prod_mem hP hP
  have n0 := nat_mem (M := M) 0
  have n1 := nat_mem (M := M) 1
  have key {s y b A' A B : ZFSet.{u}} (hs : s ∈ Seqs M) (hy : y ∈ Inds M) (hb : b ∈ Sets M)
      (hA' : A' ∈ Sets M) (hA : A ∈ Sets M) (hB : B ∈ Sets M) :
      FarReq (Sets M) A A' B p q ∧ UltraReq (Sets M) y A A' p q ∧
        (y ∈ Sets M → PointReq (Sets M) s y b A' A B p q) :=
    hr _ (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hy⟩, ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hA'⟩, ZFSet.pair_mem_prod.mpr ⟨hA, hB⟩⟩⟩)
      s hs y hy b hb A' hA' A hA B hB rfl
  have hs0 : (∅ : ZFSet.{u}) ∈ Seqs M :=
    (mem_powersetIn (prod_mem hw hw)).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩
  have ho := omega_mem_sets (M := M)
  let R := ZFSet.sep (fun x ↦ ZFSet.pair (zfNat 0) x ∈ p) (ZFSet.prod (Sets M) (Sets M))
  let F := ZFSet.sep (fun x ↦ ZFSet.pair (zfNat 1) x ∈ p) (ZFSet.prod (Sets M) (Sets M))
  let z := ZFSet.sep (fun A ↦ fam (Sets M) A ∈ p) (Sets M)
  have hR : R ∈ M := sep_mem_of_definable (by zfdef) hPP
  have hF : F ∈ M := sep_mem_of_definable (by zfdef) hPP
  have hz : z ∈ M := sep_mem_of_definable (by zfdef) hP
  have hRm {A B : ZFSet.{u}} (hA : A ∈ Sets M) (hB : B ∈ Sets M) :
      ZFSet.pair A B ∈ R ↔ rel A B ∈ p :=
    ZFSet.mem_sep.trans (and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hA, hB⟩))
  have hFm {A B : ZFSet.{u}} (hA : A ∈ Sets M) (hB : B ∈ Sets M) :
      ZFSet.pair A B ∈ F ↔ fam A B ∈ p :=
    ZFSet.mem_sep.trans (and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hA, hB⟩))
  have hzm {A : ZFSet.{u}} (hA : A ∈ Sets M) : A ∈ z ↔ fam (Sets M) A ∈ p :=
    ZFSet.mem_sep.trans (and_iff_right hA)
  have hultra {y : ZFSet.{u}} (hy : y ∈ Inds M) {V : ZFSet.{u} → Prop}
      (hV : ∀ A ∈ Sets M, V A ↔ fam y A ∈ p) : IsUltraOn ZFSet.omega (Sets M) V := by
    refine ⟨fun A hA B hB hs h ↦ ?_, fun A hA B hB C hC he h h' ↦ ?_, fun A hA B hB he ↦ ?_⟩
    · exact (hV B hB).mpr (((key hs0 hy ho hB hA ho).2.1.1 hs).resolve_left
        (hpq _ ((hV A hA).mp h)))
    · obtain ⟨D, hD, hd, h''⟩ := ((key hs0 hy ho hB hA ho).2.1.2.1.resolve_left
        (hpq _ ((hV A hA).mp h))).resolve_left (hpq _ ((hV B hB).mp h'))
      exact (hV C hC).mpr (ext_sets hD hC (fun n hn ↦ (hd n hn).trans (he n hn).symm) ▸ h'')
    · obtain ⟨D, hD, hd, h''⟩ := (key hs0 hy ho hA hA ho).2.1.2.2
      obtain rfl := ext_sets hD hB fun n hn ↦ (hd n hn).trans (he n hn).symm
      rw [hV A hA, hV D hD]
      rcases h'' with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exact iff_of_false (fun h ↦ hpq _ h h2) (not_not_intro h1)
      · exact iff_of_true h2 fun h ↦ hpq _ h h1
  have hfar : IsFarOn ZFSet.omega (Sets M) R := by
    refine ⟨fun A hA B hB h ↦ ?_, fun A hA B hB h ↦ ?_, fun A hA A' hA' B hB hs h ↦ ?_,
      fun A hA A' hA' B hB C hC he h h' ↦ ?_, fun A hA B hB h ↦ ?_⟩
    · exact (hRm hB hA).mpr ((key hs0 ind_self ho ho hA hB).1.1.resolve_left
        (hpq _ ((hRm hA hB).mp h)))
    · exact (key hs0 ind_self ho ho hA hB).1.2.1.resolve_left (hpq _ ((hRm hA hB).mp h))
    · exact (hRm hA hB).mpr (((key hs0 ind_self ho hA' hA hB).1.2.2.1 hs).resolve_left
        (hpq _ ((hRm hA' hB).mp h)))
    · obtain ⟨D, hD, hd, h''⟩ := ((key hs0 ind_self ho hA' hA hB).1.2.2.2.1.resolve_left
        (hpq _ ((hRm hA hB).mp h))).resolve_left (hpq _ ((hRm hA' hB).mp h'))
      refine (hRm hC hB).mpr (ext_sets hD hC (fun n hn ↦ (hd n hn).trans ?_) ▸ h'')
      rw [he, ZFSet.mem_union]
    · obtain ⟨C, hC, hAC, D, hD, hd, hDB⟩ :=
        (key hs0 ind_self ho ho hA hB).1.2.2.2.2.resolve_left (hpq _ ((hRm hA hB).mp h))
      exact ⟨C, hC, (hRm hA hC).mpr hAC, D, hD, hd, (hRm hD hB).mpr hDB⟩
  have hcomp : IsSeqCompactFamilyOn M ZFSet.omega (Sets M) R F := by
    refine ⟨fun n hn ↦ ?_, fun s hs ↦ ?_⟩
    · obtain ⟨x, hx, hf⟩ := ((key hs0 (ind_of_set ho) ho (num_mem_sets hn) ho ho).2.2 ho).2.1 hn
      refine ⟨x, hx, fun A hA B hB hAB hnA hB' ↦ ?_⟩
      rcases ((key hs0 (ind_of_set hx) ho (num_mem_sets hn) hA hB).2.2 hx).2.2.1.resolve_left
        (hpq _ hf) hnA with h | h
      exacts [hpq _ ((hRm hA hB).mp hAB) h, hpq _ ((hFm hx hB).mp hB') h]
    · -- Only the pairs of natural numbers in `s` matter.
      let s' := ZFSet.sep (· ∈ s) (ZFSet.prod ZFSet.omega ZFSet.omega)
      have hs' : s' ∈ Seqs M := (mem_powersetIn (prod_mem hw hw)).mpr
        ⟨sep_mem_of_definable (by zfdef) (prod_mem hw hw), ZFSet.sep_subset⟩
      obtain ⟨b, hb, hbu, x, hx, hl⟩ := ((key hs' (ind_of_set ho) ho ho ho ho).2.2 ho).2.2.2.1
      refine ⟨b, hb, hbu, x, hx, fun A hA B hB hAB hxA ↦ ?_⟩
      obtain ⟨k, hk, h⟩ := ((((key hs' (ind_of_set hx) hb ho hA hB).2.2 hx).2.2.2.2.resolve_left
        (hpq _ hl)).resolve_left (hpq _ ((hRm hA hB).mp hAB))).resolve_left
          (hpq _ ((hFm hx hA).mp hxA))
      refine ⟨k, hk, fun n hn hkn t ht hts htB ↦ hpq _ ((hFm ht hB).mp htB) (h n hn hkn t ht
        fun m hm ↦ (hts m hm).trans ?_)⟩
      exact (ZFSet.mem_sep.trans (and_iff_right (ZFSet.pair_mem_prod.mpr
        ⟨mem_of_mem_sets hb hn, hm⟩))).symm
  rcases h R hR hfar F hF (fun x hx ↦ hultra (ind_of_set hx) fun A hA ↦ hFm hx hA) hcomp z hz
    (hultra ind_self fun A hA ↦ hzm hA) with ⟨x, hx, h⟩ | ⟨A, hA, B, hB, hAf, hBf, hAB, hfree⟩
  · obtain ⟨C, hC, D, hD, h1, h2, h3⟩ := ((key hs0 (ind_of_set hx) ho ho ho ho).2.2 hx).1
    exact (h C hC D hD ((hRm hC hD).mpr h1) ((hzm hC).mpr h2) ((hFm hx hD).mpr h3)).elim
  -- The pairs of the free sequence are the values of a function on `ω₁`.
  let k := ZFSet.sep (fun x ↦ ∃ ξ ∈ aleph1In M, ∃ a ∈ Sets M, ∃ b ∈ Sets M, ZFSet.pair ξ a ∈ A ∧
    ZFSet.pair ξ b ∈ B ∧ x = ZFSet.pair ξ (rel a b)) (ZFSet.prod (aleph1In M) p)
  have hk : k ∈ M := sep_mem_of_definable (by zfdef) (prod_mem h1 hp)
  have hin {ξ a b : ZFSet.{u}} (hξ : ξ ∈ aleph1In M) (ha : a ∈ Sets M) (hb : b ∈ Sets M)
      (haA : ZFSet.pair ξ a ∈ A) (hbB : ZFSet.pair ξ b ∈ B) : rel a b ∈ p :=
    (hRm ha hb).mp (hAB ξ hξ a ha b hb haA hbB)
  have hkf : ZFSet.IsFunc (aleph1In M) p k := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ ↦ ?_⟩
    obtain ⟨a, haA, hau⟩ := hAf.2 ξ hξ
    obtain ⟨b, hbB, hbu⟩ := hBf.2 ξ hξ
    have ha := (ZFSet.pair_mem_prod.mp (hAf.1 haA)).2
    have hb := (ZFSet.pair_mem_prod.mp (hBf.1 hbB)).2
    refine ⟨rel a b, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hin hξ ha hb haA hbB⟩,
      ξ, hξ, a, ha, b, hb, haA, hbB, rfl⟩, fun x hx ↦ ?_⟩
    obtain ⟨-, ξ', -, a', -, b', -, ha', hb', he⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [hau a' ha', hbu b' hb']
  exact ⟨ran k, ran_mem hk, fun _ hy ↦ have ⟨_, h⟩ := mem_ran.mp hy
    (ZFSet.pair_mem_prod.mp (hkf.1 h)).2, hasInjectionIn_ran_of_func h1 hk hkf,
    A, (mem_funsIn h1 hP).mpr ⟨hA, hAf⟩, B, (mem_funsIn h1 hP).mpr ⟨hB, hBf⟩,
    fun ξ hξ a ha b hb haA hbB ↦ mem_ran.mpr ⟨ξ, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hin hξ ha hb haA hbB⟩, ξ, hξ, a, ha, b, hb, haA, hbB, rfl⟩⟩,
    hfree⟩

end Ground

/-! ### The extension -/

private theorem tag_ne {m n : ℕ} (h : m ≠ n) {a b : ZFSet.{u}} :
    ZFSet.pair (zfNat m) a ≠ ZFSet.pair (zfNat n) b := fun he ↦
  h (zfNat_injective (ZFSet.pair_inj.mp he).1)

private theorem tag_inj {n : ℕ} {a b c d : ZFSet.{u}} (h : ZFSet.pair (zfNat n) (ZFSet.pair a b) =
    ZFSet.pair (zfNat n) (ZFSet.pair c d)) : a = c ∧ b = d :=
  ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h).2

/-- The ultrafilter with the index `x` contains the number `n`. -/
private def Fixes (P R F n x : ZFSet.{u}) : Prop :=
  ∀ A ∈ P, ∀ B ∈ P, ZFSet.pair A B ∈ R → n ∈ A → ZFSet.pair x B ∉ F

/-- The sequence `s` converges along `b` to the point with the index `x`. -/
private def Tends (P R F s b x : ZFSet.{u}) : Prop :=
  ∀ A ∈ P, ∀ B ∈ P, ZFSet.pair A B ∈ R → ZFSet.pair x A ∈ F → ∃ k ∈ ZFSet.omega.{u}, ∀ n ∈ b,
    k ∈ n → ∀ t ∈ P, (∀ m ∈ ZFSet.omega.{u}, m ∈ t ↔ ZFSet.pair n m ∈ s) → ZFSet.pair t B ∉ F

/-- The true facts about the relation `R`, the family `F` and the ultrafilter `z`. -/
private def Holds (P S R F z e : ZFSet.{u}) : Prop :=
  (∃ A ∈ P, ∃ B ∈ P, e = rel A B ∧ ZFSet.pair A B ∈ R) ∨
  (∃ y ∈ P, ∃ A ∈ P, e = fam y A ∧ ZFSet.pair y A ∈ F) ∨
  (∃ A ∈ P, e = fam P A ∧ A ∈ z) ∨
  (∃ n ∈ P, ∃ x ∈ P, e = fix n x ∧ Fixes P R F n x) ∨
  ∃ s ∈ S, ∃ b ∈ P, ∃ x ∈ P, e = lim s b x ∧ Tends P R F s b x

section Holds

variable {P S R F z : ZFSet.{u}}

private theorem holds_rel {A B : ZFSet.{u}} (hA : A ∈ P) (hB : B ∈ P) :
    Holds P S R F z (rel A B) ↔ ZFSet.pair A B ∈ R := by
  refine ⟨?_, fun h ↦ .inl ⟨A, hA, B, hB, rfl, h⟩⟩
  rintro (⟨_, -, _, -, he, h⟩ | ⟨_, -, _, -, he, -⟩ | ⟨_, -, he, -⟩ | ⟨_, -, _, -, he, -⟩ |
    ⟨_, -, _, -, _, -, he, -⟩)
  · obtain ⟨rfl, rfl⟩ := tag_inj he
    exact h
  all_goals exact (tag_ne (by decide) he).elim

private theorem holds_fam {y A : ZFSet.{u}} (hy : y ∈ P) (hA : A ∈ P) :
    Holds P S R F z (fam y A) ↔ ZFSet.pair y A ∈ F := by
  refine ⟨?_, fun h ↦ .inr (.inl ⟨y, hy, A, hA, rfl, h⟩)⟩
  rintro (⟨_, -, _, -, he, -⟩ | ⟨_, -, _, -, he, h⟩ | ⟨_, -, he, -⟩ | ⟨_, -, _, -, he, -⟩ |
    ⟨_, -, _, -, _, -, he, -⟩)
  · exact (tag_ne (by decide) he).elim
  · obtain ⟨rfl, rfl⟩ := tag_inj he
    exact h
  · exact (ZFSet.mem_irrefl P ((tag_inj he).1 ▸ hy)).elim
  all_goals exact (tag_ne (by decide) he).elim

private theorem holds_pt {A : ZFSet.{u}} (hA : A ∈ P) :
    Holds P S R F z (fam P A) ↔ A ∈ z := by
  refine ⟨?_, fun h ↦ .inr (.inr (.inl ⟨A, hA, rfl, h⟩))⟩
  rintro (⟨_, -, _, -, he, -⟩ | ⟨_, hy, _, -, he, -⟩ | ⟨_, -, he, h⟩ | ⟨_, -, _, -, he, -⟩ |
    ⟨_, -, _, -, _, -, he, -⟩)
  · exact (tag_ne (by decide) he).elim
  · exact (ZFSet.mem_irrefl P ((tag_inj he).1 ▸ hy)).elim
  · obtain ⟨-, rfl⟩ := tag_inj he
    exact h
  all_goals exact (tag_ne (by decide) he).elim

private theorem holds_fix {n x : ZFSet.{u}} (hn : n ∈ P) (hx : x ∈ P) :
    Holds P S R F z (fix n x) ↔ Fixes P R F n x := by
  refine ⟨?_, fun h ↦ .inr (.inr (.inr (.inl ⟨n, hn, x, hx, rfl, h⟩)))⟩
  rintro (⟨_, -, _, -, he, -⟩ | ⟨_, -, _, -, he, -⟩ | ⟨_, -, he, -⟩ | ⟨_, -, _, -, he, h⟩ |
    ⟨_, -, _, -, _, -, he, -⟩)
  on_goal 4 =>
    obtain ⟨rfl, rfl⟩ := tag_inj he
    exact h
  all_goals exact (tag_ne (by decide) he).elim

private theorem holds_lim {s b x : ZFSet.{u}} (hs : s ∈ S) (hb : b ∈ P) (hx : x ∈ P) :
    Holds P S R F z (lim s b x) ↔ Tends P R F s b x := by
  refine ⟨?_, fun h ↦ .inr (.inr (.inr (.inr ⟨s, hs, b, hb, x, hx, rfl, h⟩)))⟩
  rintro (⟨_, -, _, -, he, -⟩ | ⟨_, -, _, -, he, -⟩ | ⟨_, -, he, -⟩ | ⟨_, -, _, -, he, -⟩ |
    ⟨_, -, _, -, _, -, he, h⟩)
  on_goal 5 =>
    obtain ⟨rfl, h'⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
    exact h
  all_goals exact (tag_ne (by decide) he).elim

end Holds

section Ensured

variable {M : Set ZFSet.{u}} [TransitiveModel M] {R F z U : ZFSet.{u}}

private theorem set_of_num {A : ZFSet.{u}} {T : ZFSet.{u} → Prop} (hd : Definable1 M T)
    (hT : A = ZFSet.sep T ZFSet.omega) : A ∈ Sets M :=
  (mem_powersetIn omega_mem).mpr (hT ▸ ⟨sep_mem_of_definable hd omega_mem, ZFSet.sep_subset⟩)

private theorem union_mem_sets {A B : ZFSet.{u}} (hA : A ∈ Sets M) (hB : B ∈ Sets M) :
    A ∪ B ∈ Sets M := (mem_powersetIn omega_mem).mpr
  ⟨union_mem (trans sets_mem hA) (trans sets_mem hB), fun _ hx ↦
    (ZFSet.mem_union.mp hx).elim (mem_of_mem_sets hA) (mem_of_mem_sets hB)⟩

private theorem inter_mem_sets {A B : ZFSet.{u}} (hA : A ∈ Sets M) (hB : B ∈ Sets M) :
    ZFSet.sep (· ∈ B) A ∈ Sets M := (mem_powersetIn omega_mem).mpr
  ⟨sep_mem_of_definable (by have := trans sets_mem hB; zfdef) (trans sets_mem hA),
    fun _ hx ↦ mem_of_mem_sets hA (ZFSet.mem_sep.mp hx).1⟩

private theorem compl_mem_sets {A : ZFSet.{u}} (hA : A ∈ Sets M) :
    ZFSet.sep (· ∉ A) ZFSet.omega ∈ Sets M := (mem_powersetIn omega_mem).mpr
  ⟨sep_mem_of_definable (by have := trans sets_mem hA; zfdef) omega_mem, ZFSet.sep_subset⟩

/-- If a fact is true, then the property may be derived from it, and otherwise from its negation. -/
private theorem ensured_or {e : ZFSet.{u}} (he : e ∈ Facts M) {Φ : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : e ∈ U → Ensured M (Facts M) U Φ) :
    Ensured M (Facts M) U fun p q ↦ e ∈ q ∨ Φ p q := by
  by_cases heU : e ∈ U
  · exact (h heU).mono fun _ _ ↦ .inr
  · exact (Ensured.neg facts_mem he heU).mono fun _ _ ↦ .inl

private theorem ensured_far (hR : IsFarOn ZFSet.omega (Sets M) R)
    (hU : ∀ A ∈ Sets M, ∀ B ∈ Sets M, rel A B ∈ U ↔ ZFSet.pair A B ∈ R) {A A' B : ZFSet.{u}}
    (hA : A ∈ Sets M) (hA' : A' ∈ Sets M) (hB : B ∈ Sets M) :
    Ensured M (Facts M) U (FarReq (Sets M) A A' B) := by
  have hE := facts_mem (M := M)
  have hf {A B : ZFSet.{u}} (hA : A ∈ Sets M) (hB : B ∈ Sets M) : rel A B ∈ Facts M :=
    fact_mem 0 (ind_of_set hA) hB
  have hp {A B : ZFSet.{u}} (hA : A ∈ Sets M) (hB : B ∈ Sets M) (h : ZFSet.pair A B ∈ R) :
      Ensured M (Facts M) U fun p _ ↦ rel A B ∈ p := .pos hE (hf hA hB) ((hU A hA B hB).mpr h)
  refine .and hE (ensured_or (hf hA hB) fun h ↦ ?_) (.and hE (ensured_or (hf hA hB) fun h ↦ ?_)
    (.and hE ?_ (.and hE (ensured_or (hf hA hB) fun h ↦ ensured_or (hf hA' hB) fun h' ↦ ?_)
      (ensured_or (hf hA hB) fun h ↦ ?_))))
  · exact hp hB hA (hR.1 A hA B hB ((hU A hA B hB).mp h))
  · exact .of_true hE fun _ _ ↦ hR.2.1 A hA B hB ((hU A hA B hB).mp h)
  · by_cases hs : A ⊆ A'
    · exact (ensured_or (hf hA' hB) fun h ↦ hp hA hB (hR.2.2.1 A hA A' hA' B hB hs
        ((hU A' hA' B hB).mp h))).mono fun _ _ h _ ↦ h
    · exact .of_true hE fun _ _ h ↦ (hs h).elim
  · have hC := union_mem_sets hA hA'
    exact (hp hC hB (hR.2.2.2.1 A hA A' hA' B hB _ hC rfl ((hU A hA B hB).mp h)
      ((hU A' hA' B hB).mp h'))).mono fun _ _ h ↦ ⟨_, hC, fun _ _ ↦ ZFSet.mem_union, h⟩
  · obtain ⟨C, hC, hAC, D, hD, hd, hDB⟩ := hR.2.2.2.2 A hA B hB ((hU A hA B hB).mp h)
    exact ((hp hA hC hAC).and hE (hp hD hB hDB)).mono fun _ _ h ↦ ⟨C, hC, h.1, D, hD, hd, h.2⟩

private theorem ensured_ultra {V : ZFSet.{u} → Prop} (hV : IsUltraOn ZFSet.omega (Sets M) V)
    {y : ZFSet.{u}} (hy : y ∈ Inds M) (hU : ∀ A ∈ Sets M, fam y A ∈ U ↔ V A) {A A' : ZFSet.{u}}
    (hA : A ∈ Sets M) (hA' : A' ∈ Sets M) :
    Ensured M (Facts M) U (UltraReq (Sets M) y A A') := by
  have hE := facts_mem (M := M)
  have hf {A : ZFSet.{u}} (hA : A ∈ Sets M) : fam y A ∈ Facts M := fact_mem 1 hy hA
  have hp {A : ZFSet.{u}} (hA : A ∈ Sets M) (h : V A) :
      Ensured M (Facts M) U fun p _ ↦ fam y A ∈ p := .pos hE (hf hA) ((hU A hA).mpr h)
  refine .and hE ?_ (.and hE (ensured_or (hf hA) fun h ↦ ensured_or (hf hA') fun h' ↦ ?_) ?_)
  · by_cases hs : A ⊆ A'
    · exact (ensured_or (hf hA) fun h ↦ hp hA' (hV.1 A hA A' hA' hs ((hU A hA).mp h))).mono
        fun _ _ h _ ↦ h
    · exact .of_true hE fun _ _ h ↦ (hs h).elim
  · have hC := inter_mem_sets hA hA'
    exact (hp hC (hV.2.1 A hA A' hA' _ hC (fun _ _ ↦ ZFSet.mem_sep) ((hU A hA).mp h)
      ((hU A' hA').mp h'))).mono fun _ _ h ↦ ⟨_, hC, fun _ _ ↦ ZFSet.mem_sep, h⟩
  · have hC := compl_mem_sets hA
    have hc : ∀ n ∈ ZFSet.omega.{u}, n ∈ ZFSet.sep (· ∉ A) ZFSet.omega ↔ n ∉ A := fun n hn ↦
      ZFSet.mem_sep.trans (and_iff_right hn)
    have hi := hV.2.2 A hA _ hC hc
    by_cases h : V A
    · exact ((hp hA h).and hE (.neg hE (hf hC) fun h' ↦ hi.mp ((hU _ hC).mp h') h)).mono
        fun _ _ h ↦ ⟨_, hC, hc, .inl h⟩
    · exact ((Ensured.neg hE (hf hA) fun h' ↦ h ((hU A hA).mp h')).and hE
        (hp hC (hi.mpr h))).mono fun _ _ h ↦ ⟨_, hC, hc, .inr h⟩

private theorem ensured_point (hc : IsSeqCompactFamilyOn {s | s ∈ Seqs M} ZFSet.omega
    (Sets M) R F) (hno : ¬ IsPointOn (Sets M) R F z)
    (hU : ∀ e ∈ Facts M, e ∈ U ↔ Holds (Sets M) (Seqs M) R F z e) {s y b n A B : ZFSet.{u}}
    (hs : s ∈ Seqs M) (hy : y ∈ Sets M) (hb : b ∈ Sets M) (hn : n ∈ Sets M) (hA : A ∈ Sets M)
    (hB : B ∈ Sets M) : Ensured M (Facts M) U (PointReq (Sets M) s y b n A B) := by
  have hE := facts_mem (M := M)
  have hr {A B : ZFSet.{u}} (hA : A ∈ Sets M) (hB : B ∈ Sets M) :
      rel A B ∈ Facts M ∧ (rel A B ∈ U ↔ ZFSet.pair A B ∈ R) :=
    have h := fact_mem 0 (ind_of_set hA) hB
    ⟨h, (hU _ h).trans (holds_rel hA hB)⟩
  have hf {y A : ZFSet.{u}} (hy : y ∈ Sets M) (hA : A ∈ Sets M) :
      fam y A ∈ Facts M ∧ (fam y A ∈ U ↔ ZFSet.pair y A ∈ F) :=
    have h := fact_mem 1 (ind_of_set hy) hA
    ⟨h, (hU _ h).trans (holds_fam hy hA)⟩
  have hx {n x : ZFSet.{u}} (hn : n ∈ Sets M) (hx : x ∈ Sets M) :
      fix n x ∈ Facts M ∧ (fix n x ∈ U ↔ Fixes (Sets M) R F n x) :=
    have h := fact_mem 2 (ind_of_set hn) hx
    ⟨h, (hU _ h).trans (holds_fix hn hx)⟩
  have hl {b x : ZFSet.{u}} (hb : b ∈ Sets M) (hx : x ∈ Sets M) :
      lim s b x ∈ Facts M ∧ (lim s b x ∈ U ↔ Tends (Sets M) R F s b x) :=
    have h := lim_mem hs hb hx
    ⟨h, (hU _ h).trans (holds_lim hs hb hx)⟩
  refine .and hE ?_ (.and hE ?_ (.and hE (ensured_or (hx hn hy).1 fun h ↦ ?_) (.and hE ?_
    (ensured_or (hl hb hy).1 fun h ↦ ensured_or (hr hA hB).1 fun h' ↦
      ensured_or (hf hy hA).1 fun h'' ↦ ?_))))
  · unfold IsPointOn at hno
    push Not at hno
    obtain ⟨C, hC, D, hD, h1, h2, h3⟩ := hno y hy
    have hz := fact_mem (M := M) 1 ind_self hC
    exact ((Ensured.pos hE (hr hC hD).1 ((hr hC hD).2.mpr h1)).and hE
      ((Ensured.pos hE hz ((hU _ hz).mpr ((holds_pt hC).mpr h2))).and hE
        (.pos hE (hf hy hD).1 ((hf hy hD).2.mpr h3)))).mono fun _ _ h ↦ ⟨C, hC, D, hD, h⟩
  · by_cases hnw : n ∈ ZFSet.omega
    · obtain ⟨x, hx', h⟩ := hc.1 n hnw
      exact (Ensured.pos hE (hx hn hx').1 ((hx hn hx').2.mpr h)).mono fun _ _ h _ ↦ ⟨x, hx', h⟩
    · exact .of_true hE fun _ _ h ↦ (hnw h).elim
  · by_cases hnA : n ∈ A
    · refine (ensured_or (hr hA hB).1 fun h' ↦ .neg hE (hf hy hB).1 fun hB' ↦ ?_).mono
        fun _ _ h _ ↦ h
      exact (hx hn hy).2.mp h A hA B hB ((hr hA hB).2.mp h') hnA ((hf hy hB).2.mp hB')
    · exact .of_true hE fun _ _ h ↦ (hnA h).elim
  · obtain ⟨c, hc', hcu, x, hx', h⟩ := hc.2 s hs
    exact (Ensured.pos hE (hl hc' hx').1 ((hl hc' hx').2.mpr h)).mono
      fun _ _ h ↦ ⟨c, hc', hcu, x, hx', h⟩
  · obtain ⟨k, hk, h3⟩ := (hl hb hy).2.mp h A hA B hB ((hr hA hB).2.mp h') ((hf hy hA).2.mp h'')
    have hw : ZFSet.omega.{u} ∈ M := omega_mem
    have hP := sets_mem (M := M)
    have hkM := trans hw hk
    have hbM := trans hP hb
    have hBM := trans hP hB
    have hsM := trans seqs_mem hs
    have n1 := nat_mem (M := M) 1
    refine (Ensured.neg_set hE (b := ZFSet.sep (fun e ↦ ∃ m ∈ b, k ∈ m ∧ ∃ t ∈ Sets M,
      (∀ l ∈ ZFSet.omega.{u}, l ∈ t ↔ ZFSet.pair m l ∈ s) ∧ e = fam t B) (Facts M))
      ((mem_powersetIn hE).mpr ⟨sep_mem_of_definable (by zfdef) hE, ZFSet.sep_subset⟩) ?_).mono
        fun p q h ↦ ⟨k, hk, fun m hm hkm t ht hts ↦ h (ZFSet.mem_sep.mpr
          ⟨(hf ht hB).1, m, hm, hkm, t, ht, hts, rfl⟩)⟩
    intro e he heU
    obtain ⟨-, m, hm, hkm, t, ht, hts, rfl⟩ := ZFSet.mem_sep.mp he
    exact h3 m hm hkm t ht hts ((hf ht hB).2.mp heU)

end Ensured

variable (M : CTM.{u}) {A : ZFSet.{u}} (hA : A ∈ M.carrier) {G : Set ZFSet.{u}}
  (hG : IsGeneric (collapseAleph2Poset M.carrier A hA) G)

/-- **Sequentially compact families after the collapse.** If `𝔠 = ℵ₂` and every sequentially
compact family of ultrafilters gives all points unless the relation has a free sequence of length
`ω₁`, then this remains true after a set is collapsed to `ω₂`. -/
theorem SeqCompactPointsFullIn.collapseAleph2 (h : SeqCompactPointsFullIn M.carrier)
    (hc : ContinuumEqAleph2In M.carrier) :
    SeqCompactPointsFullIn (M.extend (collapseAleph2Poset M.carrier A hA) hG).carrier := by
  intro R hR hfar F hF hFu hFc z hz hzu
  refine or_iff_not_imp_left.mpr fun hno ↦ ?_
  have hN := collapseAleph2_noNewAleph1Sequences M hA hG
  let N := (M.extend (collapseAleph2Poset M.carrier A hA) hG).carrier
  have hPN : Sets N = Sets M.carrier := hN.powersetIn_omega_eq
  rw [show powersetIn (M.extend (collapseAleph2Poset M.carrier A hA) hG).carrier ZFSet.omega =
    Sets M.carrier from hPN] at hfar hFu hFc hzu hno ⊢
  have hE := facts_mem (M := M.carrier)
  have hd : Definable1 N (Holds (Sets M.carrier) (Seqs M.carrier) R F z) := by
    have hw : ZFSet.omega.{u} ∈ N := omega_mem
    have hP := hN.subset (sets_mem (M := M.carrier))
    have hS := hN.subset (seqs_mem (M := M.carrier))
    have n0 := nat_mem (M := N) 0
    have n1 := nat_mem (M := N) 1
    have n2 := nat_mem (M := N) 2
    have n3 := nat_mem (M := N) 3
    unfold Holds Fixes Tends
    zfdef
  obtain ⟨U, hUM, hUm, hUH⟩ : ∃ U ∈ N, (∀ e ∈ Facts M.carrier, e ∈ U ↔
      Holds (Sets M.carrier) (Seqs M.carrier) R F z e) ∧
        ∀ e ∈ U, Holds (Sets M.carrier) (Seqs M.carrier) R F z e :=
    ⟨ZFSet.sep _ (Facts M.carrier), sep_mem_of_definable hd (hN.subset hE),
      fun e he ↦ ZFSet.mem_sep.trans (and_iff_right he), fun e he ↦ (ZFSet.mem_sep.mp he).2⟩
  obtain ⟨Y, -, hYU, A', hA', B', hB', hAB, hfree⟩ := collapseAleph2_structure M hA hG hE reqs_mem
    (reqs_le hc) hUM req_def good_def
    (fun p hp q _ hpq hr ↦ exists_facts h ((mem_powersetIn hE).mp hp).1 hpq hr) fun i hi ↦ by
      obtain ⟨u, hu, v, hv, rfl⟩ := ZFSet.mem_prod.mp hi
      obtain ⟨s, hs, y, hy, rfl⟩ := ZFSet.mem_prod.mp hu
      obtain ⟨v₁, hv₁, w, hw, rfl⟩ := ZFSet.mem_prod.mp hv
      obtain ⟨b, hb, A', hA', rfl⟩ := ZFSet.mem_prod.mp hv₁
      obtain ⟨A, hA, B, hB, rfl⟩ := ZFSet.mem_prod.mp hw
      have h1 := ensured_far hfar (fun A hA B hB ↦ (hUm _ (fact_mem 0 (ind_of_set hA) hB)).trans
        (holds_rel hA hB)) hA hA' hB
      have h2 : Ensured M.carrier (Facts M.carrier) U (UltraReq (Sets M.carrier) y A A') := by
        rcases ZFSet.mem_insert_iff.mp hy with rfl | hy'
        · exact ensured_ultra hzu hy (fun A hA ↦ (hUm _ (fact_mem 1 hy hA)).trans
            (holds_pt hA)) hA hA'
        · exact ensured_ultra (hFu y hy') hy (fun A hA ↦ (hUm _ (fact_mem 1 hy hA)).trans
            (holds_fam hy' hA)) hA hA'
      have h3 : Ensured M.carrier (Facts M.carrier) U fun p q ↦ y ∈ Sets M.carrier →
          PointReq (Sets M.carrier) s y b A' A B p q := by
        by_cases hy' : y ∈ Sets M.carrier
        · exact (ensured_point ⟨hFc.1, fun s hs ↦ hFc.2 s (hN.subset (trans seqs_mem hs))⟩ hno hUm
            hs hy' hb hA' hA hB).mono fun _ _ h _ ↦ h
        · exact .of_true hE fun _ _ h ↦ (hy' h).elim
      refine (h1.and hE (h2.and hE h3)).mono fun p q h s' _ y' _ b' _ C _ A₁ _ B₁ _ he ↦ ?_
      obtain ⟨h4, h5⟩ := ZFSet.pair_inj.mp he
      obtain ⟨h6, h7⟩ := ZFSet.pair_inj.mp h5
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h4
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h6
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h7
      exact h
  have hP := sets_mem (M := M.carrier)
  obtain ⟨hAM, hAf⟩ := (mem_funsIn aleph1In_mem hP).mp hA'
  obtain ⟨hBM, hBf⟩ := (mem_funsIn aleph1In_mem hP).mp hB'
  have hf : IsFreeSequenceOn M.carrier (aleph1In M.carrier) (Sets M.carrier) ZFSet.omega R A' B' :=
    ⟨hAf, hBf, fun ξ hξ a ha b hb h h' ↦ (holds_rel ha hb).mp
      (hUH _ (hYU (hAB ξ hξ a ha b hb h h'))), hfree⟩
  rw [hN.aleph1In_eq]
  exact ⟨A', hN.subset hAM, B', hN.subset hBM, hf.of_model_subset aleph1In_mem⟩

/-- If there are no Souslin trees and `𝔠 = ℵ₂`, then the last step of the constructions of universes
keeps the statement that every sequentially compact family of ultrafilters gives all points unless
the relation of being far has a free sequence. -/
theorem LastStep.seqCompactPointsFullIn {W N : CTM.{u}} (hWN : LastStep W N)
    (hT : ¬ ExistsBinarySouslinTreeIn W.carrier) (hc : ContinuumEqAleph2In W.carrier)
    (h : SeqCompactPointsFullIn W.carrier) : SeqCompactPointsFullIn N.carrier := by
  cases hWN with
  | refl => exact h
  | souslinTree hS hS' _ => exact (hT ⟨_, hS, hS'⟩).elim
  | collapse hG => exact h.collapseAleph2 W _ hG hc

/-- The last step keeps the statement about sequentially compact families of ultrafilters. -/
theorem FarRelationRows.keptByLastStep_seqCompactPoints :
    FarRelationRows.KeptByLastStep fun N : CTM.{u} ↦ SeqCompactPointsFullIn N.carrier :=
  fun _ _ hN hT hc h ↦ hN.seqCompactPointsFullIn hT hc h

end TopologyByExample.Forcing
