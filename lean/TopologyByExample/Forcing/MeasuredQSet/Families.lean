/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.Codes
public import TopologyByExample.Forcing.PointKept.Seq
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.Sequence.Subtrees
import TopologyByExample.Forcing.Proper.ClubWitness
import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
import TopologyByExample.Forcing.ProperForcingAxiom.Statement
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.Submodels.FiniteCharacter

/-!
# Sequences of trees and of tables in a submodel

Trees of finite sequences are described by sets of lists of numbers. We show that sequences of such
sets which are arithmetical over the reals of a countable elementary submodel give sequences of
trees in the submodel, and conversely. The values which the nodes of a tree decide for a name with
a given table are arithmetical as well, uniformly for sequences of trees and of tables.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MeasuredQSet

open TransitiveModel PartitionForcing PartitionForcing.Different PartitionTight Encodable
open ProperIteration CreatureQSet CreatureQSet.Params

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N B B' C f g G S : ZFSet.{u}}

/-- The set of finite sequences which corresponds to a set of lists. -/
noncomputable def tset (S : List ℕ → Prop) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ u, node u = t ∧ S u) natSeqs

/-- The nodes of the tree which corresponds to a set of lists. -/
@[simp] theorem node_mem_tset {S : List ℕ → Prop} {u : List ℕ} : node.{u} u ∈ tset S ↔ S u := by
  refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨node_mem u, u, rfl, h⟩⟩
  rintro ⟨-, v, hv, h⟩
  exact node_injective hv ▸ h

/-- The tree consists of finite sequences. -/
theorem tset_sub (S : List ℕ → Prop) : tset.{u} S ⊆ natSeqs := ZFSet.sep_subset

/-- Sets of finite sequences are determined by the lists. -/
theorem eq_of_nodes {s t : ZFSet.{u}} (hs : s ⊆ natSeqs) (ht : t ⊆ natSeqs)
    (h : ∀ u, node u ∈ s ↔ node u ∈ t) : s = t := by
  refine ZFSet.ext fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩
  · obtain ⟨u, rfl⟩ := exists_node (hs hx)
    exact (h u).mp hx
  · obtain ⟨u, rfl⟩ := exists_node (ht hx)
    exact (h u).mpr hx

/-- Every set of finite sequences corresponds to a set of lists. -/
theorem tset_node {s : ZFSet.{u}} (hs : s ⊆ natSeqs) : tset (fun u ↦ node u ∈ s) = s :=
  eq_of_nodes (tset_sub _) hs fun _ ↦ node_mem_tset

/-- The node `u` of the tree `S` decides that the value at the place `m` is `a`, for the name with
the table `G`. -/
def Val (G S : ZFSet.{u}) (u : List ℕ) (m a : ℕ) : Prop :=
  node u ∈ S ∧ ZFSet.pair (subtreeAt S (node u)) (ZFSet.pair (zfNat m) (zfNat a)) ∈ G

/-- The set `f` in `N` is the graph of the sequence `s` of members of `B`. -/
structure Family (N B f : ZFSet.{u}) (s : ℕ → ZFSet.{u}) : Prop where
  mem : f ∈ N
  set : B ∈ N
  val : ∀ i, s i ∈ B
  iff : ∀ (i : ℕ) y, ZFSet.pair (zfNat i) y ∈ f ↔ y = s i

/-- The pairs of the code of a list and the corresponding finite sequence. -/
noncomputable def nodeRel : ZFSet.{u} :=
  ZFSet.pairSep (fun n t ↦ ∃ u, n = zfNat (encode u) ∧ t = node u) ZFSet.omega natSeqs

/-- The code of a list is related to the finite sequence. -/
theorem mem_nodeRel {n : ℕ} {t : ZFSet.{u}} :
    ZFSet.pair (zfNat n) t ∈ nodeRel ↔ ∃ u, encode u = n ∧ t = node u := by
  refine pair_mem_pairSep.trans ⟨?_, ?_⟩
  · rintro ⟨-, -, u, h, rfl⟩
    exact ⟨u, (zfNat_injective h).symm, rfl⟩
  · rintro ⟨u, rfl, rfl⟩
    exact ⟨zfNat_mem_omega _, node_mem u, u, rfl, rfl⟩

section

variable (hN : ArithModel V θ N)

include hN

/-- The set of finite sequences belongs to the submodel. -/
theorem seqs_mem : natSeqs.{u} ∈ N :=
  elemSubmodel_finSeqs_mem hN.model.mem hN.model.regular hN.model.omega hN.model.elem.2.2 hN.omega
    hN.omega

/-- The relation between codes and finite sequences belongs to the submodel. -/
theorem nodeRel_mem : nodeRel ∈ N := by
  have hne := hN.nonempty
  have hω := hN.omega
  have hF := seqs_mem hN
  have h𝒩 := hN.arithClosed
  obtain ⟨ψ, hψ, hψi⟩ := exists_rel_model hN (R := fun n i v ↦ ∃ l : List ℕ,
    encode l = n ∧ l[i]? = some v) (by arith h𝒩)
  obtain ⟨φ, hφ, hφi⟩ := exists_rel_model hN (R := fun n _ _ ↦ ∃ l : List ℕ,
    encode l = n) (by arith h𝒩)
  have h1 := sep_mem_model hN.model (PPointLimit.Model.prod_mem hN.model hω hF) (R := fun q ↦
    ∃ n ∈ ZFSet.omega.{u}, ∃ t ∈ natSeqs.{u}, q = ZFSet.pair n t ∧
      ZFSet.pair n (ZFSet.pair n n) ∈ φ ∧ ∀ i ∈ ZFSet.omega.{u}, ∀ v ∈ ZFSet.omega.{u},
        (ZFSet.pair i v ∈ t → ZFSet.pair n (ZFSet.pair i v) ∈ ψ) ∧
        (ZFSet.pair n (ZFSet.pair i v) ∈ ψ → ZFSet.pair i v ∈ t)) (by bdef hne)
  refine Eq.mp (congrArg (· ∈ N) (ZFSet.ext fun q ↦ ?_)) h1
  have hψ' (u : List ℕ) (i v : ℕ) : ZFSet.pair (zfNat (encode u))
      (ZFSet.pair (zfNat i) (zfNat v)) ∈ ψ ↔ ZFSet.pair (zfNat i) (zfNat v) ∈ node.{u} u := by
    rw [hψi, pair_mem_node]
    exact ⟨fun ⟨l, h1, h2⟩ ↦ encode_injective h1 ▸ h2, fun h ↦ ⟨u, rfl, h⟩⟩
  rw [ZFSet.mem_sep, nodeRel, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨-, n, hn, t, ht, rfl, h2, h3⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨u, rfl⟩ := (hφi _ _ _).mp h2
    refine ⟨_, hn, t, ht, rfl, u, rfl, subset_antisymm ?_ ?_⟩
    · exact (seq_subset_iff ht).mpr fun i v h ↦ (hψ' u i v).mp
        ((h3 _ (zfNat_mem_omega i) _ (zfNat_mem_omega v)).1 h)
    · exact (seq_subset_iff (node_mem u)).mpr fun i v h ↦
        (h3 _ (zfNat_mem_omega i) _ (zfNat_mem_omega v)).2 ((hψ' u i v).mpr h)
  · rintro ⟨_, hn, _, ht, rfl, u, rfl, rfl⟩
    refine ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ht⟩, _, hn, _, ht, rfl, (hφi _ _ _).mpr ⟨u, rfl⟩,
      fun i hi v hv ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
    exact ⟨(hψ' u i v).mpr, (hψ' u i v).mp⟩

/-- **Arithmetical sets of lists give trees in the submodel.** -/
theorem tset_mem {A : List ℕ → Prop} (hA : Ar (reals N) A) : tset A ∈ N := by
  have hne := hN.nonempty
  have hω := hN.omega
  have hF := seqs_mem hN
  have h𝒩 := hN.arithClosed
  have hr := nodeRel_mem hN
  obtain ⟨φ, hφ, hφi⟩ := exists_rel_model hN (R := fun n _ _ ↦ ∃ l : List ℕ,
    encode l = n ∧ A l) (by arith h𝒩 [hA])
  refine Eq.mp (congrArg (· ∈ N) (ZFSet.ext fun t ↦ ?_)) (sep_mem_model hN.model hF
    (R := fun t ↦ ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n t ∈ nodeRel ∧
      ZFSet.pair n (ZFSet.pair n n) ∈ φ) (by bdef hne))
  rw [ZFSet.mem_sep, tset, ZFSet.mem_sep]
  refine and_congr_right fun ht ↦ ⟨?_, ?_⟩
  · rintro ⟨n, hn, h1, h2⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨u, rfl, rfl⟩ := mem_nodeRel.mp h1
    obtain ⟨v, h3, h4⟩ := (hφi _ _ _).mp h2
    exact ⟨u, rfl, encode_injective h3 ▸ h4⟩
  · rintro ⟨u, rfl, h⟩
    exact ⟨_, zfNat_mem_omega _, mem_nodeRel.mpr ⟨u, rfl, rfl⟩, (hφi _ _ _).mpr ⟨u, rfl, h⟩⟩

/-- **Arithmetical sequences of sets of lists give sequences of trees in the submodel.** -/
theorem exists_family {X : ℕ → List ℕ → Prop} (hX : Ar (reals N) fun p : ℕ × List ℕ ↦ X p.1 p.2)
    (hB : B ∈ N) (hXB : ∀ i, tset (X i) ∈ B) : ∃ f, Family N B f fun i ↦ tset (X i) := by
  have hne := hN.nonempty
  have hω := hN.omega
  have hF := seqs_mem hN
  have h𝒩 := hN.arithClosed
  have hr := nodeRel_mem hN
  obtain ⟨A, hA, hAi⟩ : ∃ A : ℕ × List ℕ → Prop, Ar (reals N) A ∧ ∀ i u, X i u ↔ A (i, u) :=
    ⟨_, hX, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨φ, hφ, hφi⟩ := exists_rel_model hN (R := fun i n _ ↦ ∃ l : List ℕ,
    encode l = n ∧ A (i, l)) (by arith h𝒩 [hA])
  have key (i : ℕ) {s : ZFSet.{u}} (hs : s ∈ B) : (s ∈ B ∧ (∀ t ∈ s, t ∈ natSeqs.{u}) ∧
      ∀ n ∈ ZFSet.omega.{u}, ∀ t ∈ natSeqs.{u}, ZFSet.pair n t ∈ nodeRel →
        (t ∈ s → ZFSet.pair (zfNat i) (ZFSet.pair n n) ∈ φ) ∧
        (ZFSet.pair (zfNat i) (ZFSet.pair n n) ∈ φ → t ∈ s)) ↔ s = tset (X i) := by
    have h1 (u : List ℕ) : ZFSet.pair (zfNat i) (ZFSet.pair (zfNat (encode u))
        (zfNat (encode u))) ∈ φ ↔ X i u := by
      rw [hφi, hAi]
      exact ⟨fun ⟨l, h, h'⟩ ↦ encode_injective h ▸ h', fun h ↦ ⟨u, rfl, h⟩⟩
    constructor
    · rintro ⟨-, h2, h3⟩
      refine eq_of_nodes (fun t ht ↦ h2 t ht) (tset_sub _) fun u ↦ ?_
      obtain ⟨h4, h5⟩ := h3 _ (zfNat_mem_omega (encode u)) _ (node_mem u)
        (mem_nodeRel.mpr ⟨u, rfl, rfl⟩)
      rw [node_mem_tset, ← h1]
      exact ⟨h4, h5⟩
    · rintro rfl
      refine ⟨hs, fun t ht ↦ tset_sub _ ht, fun n hn t _ h ↦ ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨u, rfl, rfl⟩ := mem_nodeRel.mp h
      rw [node_mem_tset, ← h1]
      exact ⟨id, id⟩
  refine ⟨_, sep_mem_model hN.model (PPointLimit.Model.prod_mem hN.model hω hB) (R := fun q ↦
    ∃ i ∈ ZFSet.omega.{u}, ∃ s ∈ B, q = ZFSet.pair i s ∧ s ∈ B ∧ (∀ t ∈ s, t ∈ natSeqs.{u}) ∧
      ∀ n ∈ ZFSet.omega.{u}, ∀ t ∈ natSeqs.{u}, ZFSet.pair n t ∈ nodeRel →
        (t ∈ s → ZFSet.pair i (ZFSet.pair n n) ∈ φ) ∧
        (ZFSet.pair i (ZFSet.pair n n) ∈ φ → t ∈ s)) (by bdef hne), hB, hXB, fun i y ↦ ?_⟩
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨-, i', -, s, hs, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (key i hs).mp h
  · rintro rfl
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, hXB i⟩, _, zfNat_mem_omega i, _, hXB i, rfl,
      (key i (hXB i)).mpr rfl⟩

/-- Constant sequences. -/
theorem family_const {b : ZFSet.{u}} (hB : B ∈ N) (hb : b ∈ N) (hbB : b ∈ B) :
    ∃ f, Family N B f fun _ ↦ b := by
  have hne := hN.nonempty
  have hω := hN.omega
  refine ⟨_, sep_mem_model hN.model (PPointLimit.Model.prod_mem hN.model hω hB) (R := fun q ↦
    ∃ i ∈ ZFSet.omega.{u}, q = ZFSet.pair i b) (by bdef hne), hB, fun _ ↦ hbB, fun i y ↦ ?_⟩
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨-, i', -, he⟩
    exact (ZFSet.pair_inj.mp he).2
  · rintro rfl
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, hbB⟩, _, zfNat_mem_omega i, rfl⟩

omit hN [TransitiveModel V] in
/-- Bounded quantification over the members of a sequence. -/
theorem Family.exists_iff {s : ℕ → ZFSet.{u}} (h : Family N B f s) {i : ℕ} {R : ZFSet.{u} → Prop} :
    (∃ S ∈ B, ZFSet.pair (zfNat i) S ∈ f ∧ R S) ↔ R (s i) := by
  constructor
  · rintro ⟨S, -, h1, h2⟩
    exact (h.iff i S).mp h1 ▸ h2
  · exact fun h1 ↦ ⟨_, h.val i, (h.iff i _).mpr rfl, h1⟩

/-- **The trees in a sequence are arithmetical.** -/
theorem Family.ar_tree {s : ℕ → ZFSet.{u}} (h : Family N B f s) :
    Ar (reals N) fun p : ℕ × List ℕ ↦ node p.2 ∈ s p.1 := by
  have hne := hN.nonempty
  have hω := hN.omega
  have hF := seqs_mem hN
  have hf := h.mem
  have hB := h.set
  have h1 := sep_mem_model hN.model (PPointLimit.Model.prod_mem hN.model hω hF) (R := fun q ↦
    ∃ i ∈ ZFSet.omega.{u}, ∃ t ∈ natSeqs.{u}, q = ZFSet.pair i t ∧
      ∃ S ∈ B, ZFSet.pair i S ∈ f ∧ t ∈ S) (by bdef hne)
  refine (ar_node₂ hN h1).of_iff fun ⟨i, u⟩ ↦ ?_
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨-, i', -, t, -, he, h2⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (h.exists_iff (R := fun S ↦ node u ∈ S)).mp h2
  · exact fun h2 ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, node_mem u⟩, _, zfNat_mem_omega i,
      _, node_mem u, rfl, (h.exists_iff (R := fun S ↦ node u ∈ S)).mpr h2⟩

/-- **The decided values are arithmetical**, uniformly for sequences of tables and of trees whose
cones belong to a set in the submodel. -/
theorem Family.ar_val {s r : ℕ → ZFSet.{u}} (h : Family N B f s) (h' : Family N B' g r)
    (hC : C ∈ N) (hsC : ∀ i, ∀ v ∈ s i, subtreeAt (s i) v ∈ C) :
    Ar (reals N) fun p : (ℕ × ℕ) × List ℕ × ℕ × ℕ ↦
      Val (r p.1.1) (s p.1.2) p.2.1 p.2.2.1 p.2.2.2 := by
  have hne := hN.nonempty
  have hω := hN.omega
  have hF := seqs_mem hN
  have h𝒩 := hN.arithClosed
  have hr := nodeRel_mem hN
  have hf := h.mem
  have hB := h.set
  have hg := h'.mem
  have hB' := h'.set
  obtain ⟨φ, hφ, hφi⟩ := exists_rel_model hN (R := fun n k i ↦ ∃ x : List ℕ × ℕ × ℕ,
    encode ((k, i), x) = n) (by arith h𝒩)
  obtain ⟨ψ, hψ, hψi⟩ := exists_rel_model hN (R := fun n m a ↦ ∃ (x : ℕ × ℕ) (u : List ℕ),
    encode (x, u, m, a) = n) (by arith h𝒩)
  obtain ⟨χ, hχ, hχi⟩ := exists_rel_model hN (R := fun n e _ ↦ ∃ (x : ℕ × ℕ) (u : List ℕ)
    (y : ℕ × ℕ), encode (x, u, y) = n ∧ encode u = e) (by arith h𝒩)
  have h1 := RandomGuess.ar_mem (hN.real (R := fun n ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u},
    ∃ m ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u}, ∃ e ∈ ZFSet.omega.{u}, ∃ t ∈ natSeqs.{u},
      ZFSet.pair n (ZFSet.pair k i) ∈ φ ∧ ZFSet.pair n (ZFSet.pair m a) ∈ ψ ∧
      ZFSet.pair n (ZFSet.pair e e) ∈ χ ∧ ZFSet.pair e t ∈ nodeRel ∧
      ∃ S ∈ B, ZFSet.pair i S ∈ f ∧ ∃ G ∈ B', ZFSet.pair k G ∈ g ∧ t ∈ S ∧
        ∃ c ∈ C, ((∀ x ∈ c, x ∈ S ∧ ((∀ y ∈ x, y ∈ t) ∨ ∀ y ∈ t, y ∈ x)) ∧
          ∀ x ∈ S, ((∀ y ∈ x, y ∈ t) ∨ ∀ y ∈ t, y ∈ x) → x ∈ c) ∧
            ZFSet.pair c (ZFSet.pair m a) ∈ G) (by bdef hne))
  refine (h1.comp h𝒩 Primrec.encode).of_iff fun ⟨⟨k, i⟩, u, m, a⟩ ↦ ?_
  constructor
  · rintro ⟨k', hk, i', hi, m', hm, a', ha, e, he, t, -, h2, h3, h4, h5, h6⟩
    obtain ⟨k', rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨m', rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨a', rfl⟩ := mem_omega_iff.mp ha
    obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
    obtain ⟨x, h2⟩ := (hφi _ _ _).mp h2
    obtain ⟨x', u', h3⟩ := (hψi _ _ _).mp h3
    obtain ⟨x'', u'', y, h4', rfl⟩ := (hχi _ _ _).mp h4
    obtain ⟨u₃, h7, rfl⟩ := mem_nodeRel.mp h5
    have h2 := encode_injective h2
    have h3 := encode_injective h3
    have h4 := encode_injective h4'
    have h7 := encode_injective h7
    simp only [Prod.mk.injEq] at h2 h3 h4
    obtain ⟨⟨rfl, rfl⟩, -⟩ := h2
    obtain ⟨-, -, rfl, rfl⟩ := h3
    obtain ⟨-, rfl, -⟩ := h4
    subst h7
    obtain ⟨h8, h9⟩ := (h.exists_iff (R := fun S ↦ ∃ G ∈ B', ZFSet.pair (zfNat k') G ∈ g ∧ _)).mp h6
    obtain ⟨-, h10, h11, c, -, h12, h13⟩ := h9
    rw [(h'.iff _ _).mp h10] at h13
    exact ⟨h11, PointKept.eq_cone_iff.mpr h12 ▸ h13⟩
  · rintro ⟨h2, h3⟩
    exact ⟨_, zfNat_mem_omega k, _, zfNat_mem_omega i, _, zfNat_mem_omega m, _, zfNat_mem_omega a,
      _, zfNat_mem_omega (encode u), _, node_mem u, (hφi _ _ _).mpr ⟨_, rfl⟩,
      (hψi _ _ _).mpr ⟨_, _, rfl⟩, (hχi _ _ _).mpr ⟨_, _, _, rfl, rfl⟩,
      mem_nodeRel.mpr ⟨u, rfl, rfl⟩, _, h.val i, (h.iff i _).mpr rfl, _, h'.val k,
      (h'.iff k _).mpr rfl, h2, _, hsC i _ h2, PointKept.eq_cone_iff.mp rfl, h3⟩

end

end TopologyByExample.Forcing.MeasuredQSet
