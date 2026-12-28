/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.ClopenChainQuotient
import TopologyByExample.OpenProblems.Resolved.CountableDiagonal
import TopologyByExample.OpenProblems.Resolved.RemainderStars
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
import TopologyByExample.Theorems.TinyBundle033
import TopologyByExample.Theorems.TinyBundle047
import TopologyByExample.Theorems.Connectedness

/-!
# A chain of clopens in the remainder under CH

Insert a pair of cuts for each nonempty basic open set. At each countable stage the
almost P-space property supplies a clopen patch on which all previous cuts are
constant. The F-space property supplies a clopen separator between the lower and
upper cuts. Removing and adjoining the patch gives two comparable new cuts.

We use Deklan Webster's description of clopens of the remainder and his separation
lemma for countable families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.RemainderChain

open Solutions.TbeOp2653 ClopenPatterns PearlTopologyProceedings1 RemainderStars

private abbrev R := BetaNatRemainder

private theorem gdelta : NonemptyGdeltaInterior R :=
  NonemptyGdeltaInterior.of_homeomorph remainderHomeomorph
    StoneCechRemainder.nonemptyGdeltaInterior

private theorem patch (U : Set R) (hu : IsOpen U) {x : R} (hx : x ∈ U)
    (D : ℕ → Set R) (hd : ∀ n, IsClopen (D n)) :
    ∃ G : Set R, IsClopen G ∧ G.Nonempty ∧ G ⊆ U ∧
      ∀ n, (x ∈ D n → G ⊆ D n) ∧ (x ∉ D n → Disjoint G (D n)) := by
  classical
  let V (n : ℕ) := if x ∈ D n then D n else (D n)ᶜ
  have hv (n) : IsOpen (V n) := by
    unfold V
    split
    · exact (hd n).isOpen
    · exact (hd n).compl.isOpen
  have xm : x ∈ ⋂ n, V n := mem_iInter.mpr fun n ↦ by
    by_cases h : x ∈ D n <;> simp [V, h]
  obtain ⟨y, hy⟩ := gdelta (U ∩ ⋂ n, V n)
    (hu.isGδ.inter (IsGδ.iInter_of_isOpen hv)) ⟨x, hx, xm⟩
  obtain ⟨G, hg, yG, sub⟩ := exists_isClopen_subset isOpen_interior hy
  have sub' := sub.trans interior_subset
  refine ⟨G, hg, ⟨y, yG⟩, sub'.trans inter_subset_left, fun n ↦ ?_⟩
  have h : G ⊆ V n := fun _ hw ↦ mem_iInter.mp (sub' hw).2 n
  constructor
  · intro e
    simpa [V, e] using h
  · intro e
    exact disjoint_left.mpr fun _ hw ↦ show _ ∉ D n by simpa [V, e] using h hw

private theorem insert_pair (U : Set R) (hu : IsOpen U) (hn : U.Nonempty)
    (S : Set (Set R)) (hc : S.Countable) (hs : S.Nonempty)
    (cl : ∀ A ∈ S, IsClopen A) (lin : ∀ A ∈ S, ∀ B ∈ S, A ⊆ B ∨ B ⊆ A) :
    ∃ A B : Set R, IsClopen A ∧ IsClopen B ∧ A ⊂ B ∧ B \ A ⊆ U ∧
      ∀ D ∈ S, D ⊆ A ∨ B ⊆ D := by
  classical
  obtain ⟨x, hx⟩ := hn
  obtain ⟨D, rfl⟩ := hc.exists_eq_range hs
  have hd n := cl _ (mem_range_self (f := D) n)
  obtain ⟨G, hg, ⟨y, hy⟩, sub, hG⟩ := patch U hu hx D hd
  let L n := if x ∈ D n then ∅ else D n
  let H n := if x ∈ D n then (D n)ᶜ else ∅
  have hl (n) : IsClopen (L n) := by
    unfold L
    split
    exacts [isClopen_empty, hd n]
  have hh (n) : IsClopen (H n) := by
    unfold H
    split
    exacts [(hd n).compl, isClopen_empty]
  have hdj (m n) : Disjoint (L m) (H n) := by
    by_cases hm : x ∈ D m
    · simp [L, hm]
    by_cases hn : x ∈ D n
    · have sub := (lin _ (mem_range_self m) _ (mem_range_self n)).resolve_right
        (fun h ↦ hm (h hn))
      simpa [L, H, hm, hn] using disjoint_compl_right.mono_left sub
    · simp [H, hn]
  choose A hA using fun n ↦ exists_star_eq (hl n)
  choose B hB using fun n ↦ exists_star_eq (hh n)
  obtain ⟨C, hlo, hhi⟩ := exists_separation (A := A) (B := B) fun m n ↦
    disjoint_star_iff.mp (by rw [← hA m, ← hB n]; exact hdj m n)
  let W := RemainderStars.star C
  have hw : IsClopen W := isClopen_star C
  refine ⟨W \ G, W ∪ G, hw.inter hg.compl, hw.union hg, ⟨sdiff_subset.trans subset_union_left,
    fun h ↦ (h (Or.inr hy : y ∈ W ∪ G)).2 hy⟩, ?_, ?_⟩
  · rintro z ⟨hz, h⟩
    apply sub
    by_contra hzg
    exact h ⟨hz.resolve_right hzg, hzg⟩
  · rintro _ ⟨n, rfl⟩
    by_cases hn : x ∈ D n
    · right
      refine union_subset ?_ ((hG n).1 hn)
      have h : Disjoint (H n) W := (hB n).symm ▸ disjoint_star_iff.mpr (hhi n)
      rw [show H n = (D n)ᶜ from ite_eq_left hn] at h
      exact fun _ hz ↦ by_contra fun he ↦ disjoint_left.mp h he hz
    · left
      have h : L n ⊆ W := (hA n).trans_subset (star_subset_iff.mpr (hlo n))
      rw [show L n = D n from ite_eq_right hn] at h
      exact fun _ hz ↦ ⟨h hz, fun h' ↦ disjoint_left.mp ((hG n).2 hn) h' hz⟩

private abbrev Pair := Set R × Set R
private abbrev Request := {V : Set ℕ // V.Infinite}

private def cuts (p : Pair) : Set (Set R) := {p.1, p.2}

private def family (F : Set Pair) := ⋃ p ∈ F, cuts p

private def Rel (p q : Pair) : Prop :=
  ∀ A ∈ cuts p, ∀ B ∈ cuts q, IsClopen A ∧ IsClopen B ∧ (A ⊆ B ∨ B ⊆ A)

private def Valid (F : Set Pair) : Prop := ∀ p ∈ F, ∀ q ∈ F, Rel p q

private lemma chain {F : Set Pair} (hf : Valid F) {A B : Set R}
    (ha : A ∈ family F) (hb : B ∈ family F) :
    IsClopen A ∧ IsClopen B ∧ (A ⊆ B ∨ B ⊆ A) := by
  obtain ⟨p, hp, ha⟩ := mem_iUnion₂.mp ha
  obtain ⟨q, hq, hb⟩ := mem_iUnion₂.mp hb
  exact hf p hp q hq A ha B hb

private def Hits (V : Request) (p : Pair) : Prop :=
  p.1 ⊂ p.2 ∧ p.2 \ p.1 ⊆ RemainderStars.star V.val

private lemma extend (V : Request) (F : Set Pair) (seed : {(∅, ∅)} ⊆ F)
    (hc : F.Countable) (hf : Valid F) :
    ∃ x, Hits V x ∧ Rel x x ∧ ∀ y ∈ F, Rel x y := by
  have hn : (family F).Nonempty := ⟨∅, mem_iUnion₂.mpr
    ⟨(∅, ∅), seed (mem_singleton _), by simp [cuts]⟩⟩
  have hc' : (family F).Countable :=
    hc.biUnion fun _ _ ↦ (countable_singleton _).insert _
  obtain ⟨A, B, ha, hb, hab, sub, comp⟩ := insert_pair _
    (isClopen_star V.val).isOpen (star_nonempty V.property) _ hc' hn
    (fun _ h ↦ (chain hf h h).1) (fun _ h _ k ↦ (chain hf h k).2.2)
  refine ⟨(A, B), ⟨hab, sub⟩, ?_, ?_⟩
  · simp [Rel, cuts, ha, hb, hab.subset]
  · intro y hy C hC D hD
    have hm : D ∈ family F := mem_iUnion₂.mpr ⟨y, hy, hD⟩
    have hd := (chain hf hm hm).1
    have he := comp D hm
    simp only [cuts, mem_insert_iff, mem_singleton_iff] at hC
    rcases hC with rfl | rfl
    · exact ⟨ha, hd, he.symm.imp_left (hab.subset.trans ·)⟩
    · exact ⟨hb, hd, he.symm.imp_right (·.trans hab.subset)⟩

private theorem basis (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ S : Set (Set R), ClopenChainQuotient.Basis S := by
  have ht : #Request ≤ 𝔠 := (mk_subtype_le _).trans (by simp [two_power_aleph0])
  have : Nonempty Request := ⟨⟨univ, infinite_univ⟩⟩
  have symm (p q) (h : Rel p q) : Rel q p := by
    intro A ha B hb
    obtain ⟨hc, hd, e⟩ := h B hb A ha
    exact ⟨hd, hc, e.symm⟩
  have seed : Valid {(∅, ∅)} := by simp [Valid, Rel, cuts, isClopen_empty]
  obtain ⟨F, _, hf, hit⟩ := CountableDiagonal.build ch ht (countable_singleton _)
    Rel symm seed (fun _ ↦ Valid) Hits
    (fun _ _ _ sub h p hp q hq ↦ h p (sub hp) q (sub hq)) extend
  refine ⟨family F, fun _ h ↦ (chain hf h h).1, fun _ h _ k ↦ (chain hf h k).2.2, ?_⟩
  rintro U hu ⟨x, hx⟩
  obtain ⟨V, hv, sub⟩ := exists_star_subset hu hx
  obtain ⟨p, hp, hs, hs'⟩ := hit ⟨V, infinite_of_mem hv⟩ hf
  exact ⟨p.1, mem_iUnion₂.mpr ⟨p, hp, by simp [cuts]⟩,
    p.2, mem_iUnion₂.mpr ⟨p, hp, by simp [cuts]⟩, hs, hs'.trans sub⟩

/-- Under CH the Stone–Čech remainder of the naturals maps irreducibly onto a continuum. -/
public theorem op984 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PearlH10BetaNatRemainderIrreducibleOntoCont := by
  have : Nonempty R := ⟨remainderHomeomorph.symm (Classical.arbitrary _)⟩
  obtain ⟨_, h⟩ := basis ch
  apply ClopenChainQuotient.image h
  intro x hx
  exact not_isOpen_singleton (remainderHomeomorph x)
    (by simpa using remainderHomeomorph.isOpenMap _ hx)

end TopologyByExample.OpenProblems.Resolved.RemainderChain
