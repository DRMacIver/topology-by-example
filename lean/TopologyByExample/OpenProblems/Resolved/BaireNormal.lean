/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.CodedLine

/-!
# A normal space with equal Borel and Baire sets that is not perfectly normal

In the space of finite sequences with coded isolated points every subset is a Baire set. We show
that the closed set of all finite sequences is not a `G_δ` set.

Let `O k` be open sets which contain all finite sequences. By recursion we construct finite
sequences of keys that extend each other, an increasing sequence of finite families of sets of
isolated points, and a finite sequence of bits for every member of these families. At stage `k` we
go through all patterns on the current family, that is, through all possibilities for the
membership of an isolated point in its members. For each pattern the finite sequence is extended by
one key whose code gives the assigned bits followed by the values of the pattern, and then the
sequences of bits for new sets are chosen according to a neighbourhood of the new finite sequence in
`O k`. At the end take an isolated point `d` for the union of the finite sequences and for a code
which gives the assigned bits. At each stage one of the patterns was right for `d`, so `d` is
in `O k`. This settles TBE-OP-0128, a question of Katětov and Balogh.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.OpenProblems.Resolved.BaireNormal

open CodedLine CodedLine.Pos

/-! ### Conditions -/

/-- A finite sequence of keys, a lower bound for the numbers of later keys, a finite family of sets
of isolated points and finite sequences of bits for them. -/
private structure Cond where
  s : List Key
  L : ℕ
  F : Finset (Set Pt)
  σ : Set Pt → List Bool

/-- The second condition extends the first one and does not change the bits for the sets in `𝒜`. -/
private structure Le (𝒜 : Finset (Set Pt)) (p q : Cond) : Prop where
  len : p.s.length ≤ q.s.length
  seq : ∀ n < p.s.length, q.s[n]? = p.s[n]?
  num : p.L ≤ q.L
  new : ∀ n ≥ p.s.length, ∀ ξ, q.s[n]? = some ξ → p.L ≤ ξ.1
  fam : p.F ⊆ q.F
  bits : ∀ B ∈ 𝒜, q.σ B = p.σ B
  ext : ∀ B ∈ p.F, ∀ k < (p.σ B).length, k < (q.σ B).length ∧
    (q.σ B).getD k false = (p.σ B).getD k false

private theorem Le.refl (𝒜 : Finset (Set Pt)) (p : Cond) : Le 𝒜 p p where
  len := le_rfl
  seq _ _ := rfl
  num := le_rfl
  new n hn ξ h := by
    rw [List.getElem?_eq_none hn] at h
    cases h
  fam := Finset.Subset.refl _
  bits _ _ := rfl
  ext _ _ _ hk := ⟨hk, rfl⟩

private theorem Le.trans {𝒜 : Finset (Set Pt)} {p q r : Cond} (h : Le 𝒜 p q) (h' : Le 𝒜 q r) :
    Le 𝒜 p r where
  len := h.len.trans h'.len
  seq n hn := (h'.seq n (hn.trans_le h.len)).trans (h.seq n hn)
  num := h.num.trans h'.num
  new n hn ξ hξ := by
    rcases lt_or_ge n q.s.length with hq | hq
    · exact h.new n hn ξ ((h'.seq n hq).symm.trans hξ)
    · exact h.num.trans (h'.new n hq ξ hξ)
  fam := h.fam.trans h'.fam
  bits B hB := (h'.bits B hB).trans (h.bits B hB)
  ext B hB k hk := by
    have h1 := h.ext B hB k hk
    have h2 := h'.ext B (h.fam hB) k h1.1
    exact ⟨h2.1, h2.2.trans h1.2⟩

private theorem Le.mono {𝒜 𝒜' : Finset (Set Pt)} {p q : Cond} (h : Le 𝒜 p q) (h𝒜 : 𝒜' ⊆ 𝒜) :
    Le 𝒜' p q :=
  { h with bits := fun B hB => h.bits B (h𝒜 hB) }

/-- The isolated point `d` obeys the condition; the bits are complete for the sets in `𝒜`. -/
private structure Obeys (𝒜 : Finset (Set Pt)) (p : Cond) (d : Pt) : Prop where
  seq : ∀ n < p.s.length, (pt d).term n = p.s[n]?
  new : ∀ n ≥ p.s.length, p.L ≤ ((data d).1 n).1
  bits : ∀ B ∈ 𝒜, (val (data d).2 B).1 = p.σ B
  ext : ∀ B ∈ p.F, ∀ k < (p.σ B).length, lab B (pt d) k = (p.σ B).getD k false

private theorem Obeys.of_le {𝒜 : Finset (Set Pt)} {p q : Cond} {d : Pt} (h : Obeys 𝒜 q d)
    (hpq : Le 𝒜 p q) : Obeys 𝒜 p d where
  seq n hn := (h.seq n (hn.trans_le hpq.len)).trans (hpq.seq n hn)
  new n hn := by
    rcases lt_or_ge n q.s.length with hq | hq
    · exact hpq.new n hn _ (h.seq n hq).symm
    · exact hpq.num.trans (h.new n hq)
  bits B hB := (h.bits B hB).trans (hpq.bits B hB)
  ext B hB k hk := by
    have h1 := hpq.ext B hB k hk
    exact (h.ext B (hpq.fam hB) k h1.1).trans h1.2

private theorem lab_pt (B : Set Pt) (d : Pt) [Decidable (d ∈ B)] (k : ℕ) :
    lab B (pt d) k = app ((val (data d).2 B).1, decide (d ∈ B)) k := by
  rw [lab]
  congr!

/-! ### One pattern -/

open Classical in
/-- Extend a condition so that the points which obey it and have the given pattern are in `O`. -/
private theorem step {O : Set CodedLine.Pos} (hO : IsOpen O) (hOn : ∀ t, node t ∈ O)
    (p : Cond) {𝒜 : Finset (Set Pt)} (h𝒜 : 𝒜 ⊆ p.F) (P : Set Pt → Bool) :
    ∃ (q : Cond) (H : Set Pt), H.Finite ∧ Le 𝒜 p q ∧ p.s.length < q.s.length ∧
      ∀ d, Obeys 𝒜 q d → (∀ B ∈ 𝒜, decide (d ∈ B) = P B) → d ∉ H → pt d ∈ O := by
  obtain ⟨c, hc⟩ := exists_code p.F.countable_toSet fun B => (p.σ B, P B)
  let t : List Key := p.s ++ [(p.L, c)]
  have htl : t.length = p.s.length + 1 := by simp [t]
  have hts (n : ℕ) (hn : n < p.s.length) : t[n]? = p.s[n]? := List.getElem?_append_left hn
  have htn : t[p.s.length]? = some (p.L, c) := by simp [t]
  have hlab (B : Set Pt) (hB : B ∈ p.F) (k : ℕ) : lab B (node t) k = app (p.σ B, P B) k := by
    have h1 : t.getLast? = some (p.L, c) := by simp [t]
    simp only [lab, h1]
    rw [hc B hB]
  obtain ⟨𝒢, l, H, hW⟩ := isOpen_iff.mp hO t (hOn t)
  let σ (B : Set Pt) : List Bool := if B ∈ 𝒜 then p.σ B else
    (List.range (max l (p.σ B).length)).map (lab B (node t))
  have hσ1 (B : Set Pt) (hB : B ∈ 𝒜) : σ B = p.σ B := ite_eq_left hB
  have hσ2 (B : Set Pt) (hB : B ∉ 𝒜) :
      σ B = (List.range (max l (p.σ B).length)).map (lab B (node t)) := ite_eq_right hB
  have hσ3 (B : Set Pt) (hB : B ∉ 𝒜) (k : ℕ) (hk : k < max l (p.σ B).length) :
      k < (σ B).length ∧ (σ B).getD k false = lab B (node t) k := by
    rw [hσ2 B hB]
    constructor
    · simpa using hk
    · simp [List.getD, List.getElem?_range hk]
  refine ⟨⟨t, max p.L l, p.F ∪ 𝒢, σ⟩, H, H.finite_toSet, ⟨?_, hts, le_max_left _ _, ?_,
    Finset.subset_union_left, hσ1, ?_⟩, ?_, ?_⟩
  · exact htl ▸ Nat.le_succ _
  · intro n hn ξ h
    have hn' : n < t.length := (List.getElem?_eq_some_iff.mp h).1
    obtain rfl : n = p.s.length := by lia
    rw [htn] at h
    cases h
    exact le_rfl
  · intro B hB k hk
    by_cases hB' : B ∈ 𝒜
    · change k < (σ B).length ∧ (σ B).getD k false = _
      rw [hσ1 B hB']
      exact ⟨hk, rfl⟩
    · obtain ⟨h1, h2⟩ := hσ3 B hB' k (lt_max_of_lt_right hk)
      exact ⟨h1, h2.trans ((hlab B hB k).trans (app_of_lt hk))⟩
  · exact htl ▸ Nat.lt_succ_self _
  · intro d hd hP hdH
    refine hW ⟨hd.seq, fun n hn ξ h => ?_, fun B hB k hk => ?_, fun e he h => ?_⟩
    · cases h
      exact (le_max_right _ _).trans (hd.new n hn)
    · by_cases hB' : B ∈ 𝒜
      · rw [lab_pt, hd.bits B hB', hP B hB', hlab B (h𝒜 hB') k]
        exact congrArg (fun s => app (s, P B) k) (hσ1 B hB')
      · obtain ⟨h1, h2⟩ := hσ3 B hB' k (lt_max_of_lt_left hk)
        exact (hd.ext B (Finset.mem_union_right _ hB) k h1).trans h2
    · cases h
      exact hdH he

/-- Extend a condition so that all points which obey it are in `O`, up to finitely many. -/
private theorem exists_extension {O : Set CodedLine.Pos} (hO : IsOpen O) (hOn : ∀ t, node t ∈ O)
    (p : Cond) :
    ∃ (q : Cond) (H : Set Pt), H.Finite ∧ Le p.F p q ∧ p.s.length < q.s.length ∧
      ∀ d, Obeys q.F q d → d ∉ H → pt d ∈ O := by
  classical
  have key (Q : Finset (Finset (Set Pt))) : ∃ (q : Cond) (H : Set Pt), H.Finite ∧ Le p.F p q ∧
      ∀ d, Obeys p.F q d → p.F.filter (d ∈ ·) ∈ Q → d ∉ H → pt d ∈ O := by
    induction Q using Finset.induction_on with
    | empty => exact ⟨p, ∅, finite_empty, .refl _ _, fun d _ h => by simp at h⟩
    | insert P Q _ ih =>
      obtain ⟨q, H, hH, hpq, hq⟩ := ih
      obtain ⟨r, H', hH', hqr, -, hr⟩ := step hO hOn q hpq.fam fun B => decide (B ∈ P)
      refine ⟨r, H ∪ H', hH.union hH', hpq.trans hqr, fun d hd h hdH => ?_⟩
      rcases Finset.mem_insert.mp h with h | h
      · refine hr d hd (fun B hB => ?_) fun h' => hdH (Or.inr h')
        rw [← h]
        simp [hB]
      · exact hq d (hd.of_le hqr) h fun h' => hdH (Or.inl h')
  obtain ⟨q, H, hH, hpq, hq⟩ := key p.F.powerset
  obtain ⟨r, H', -, hqr, hlt, -⟩ := step hO hOn q hpq.fam fun _ => false
  refine ⟨r, H, hH, hpq.trans hqr, hpq.len.trans_lt hlt, fun d hd hdH => ?_⟩
  have hd' : Obeys p.F r d := ⟨hd.seq, hd.new, fun B hB => hd.bits B (hqr.fam (hpq.fam hB)), hd.ext⟩
  exact hq d (hd'.of_le hqr) (Finset.mem_powerset.mpr (Finset.filter_subset _ _)) hdH

/-! ### The recursion -/

private theorem not_isGδ : ¬ IsGδ (range node) := by
  classical
  intro h
  obtain ⟨O, hO, hOe⟩ := isGδ_iff_eq_iInter_nat.mp h
  have hOn (k : ℕ) (t : List Key) : node t ∈ O k := mem_iInter.mp (hOe ▸ mem_range_self t) k
  choose nxt H hH hle hlt hin using fun (k : ℕ) (p : Cond) => exists_extension (hO k) (hOn k) p
  let p (k : ℕ) : Cond := k.rec ⟨[], 0, ∅, fun _ => []⟩ fun k q => nxt k q
  have hp (k : ℕ) : p (k + 1) = nxt k (p k) := rfl
  have hstep (k : ℕ) : Le (p k).F (p k) (p (k + 1)) := hle k (p k)
  have hmono {j k : ℕ} (hjk : j ≤ k) : Le (p j).F (p j) (p k) := by
    induction k, hjk using Nat.le_induction with
    | base => exact .refl _ _
    | succ k _ ih => exact ih.trans ((hstep k).mono ih.fam)
  have hlen (k : ℕ) : k ≤ (p k).s.length := by
    induction k with
    | zero => exact Nat.zero_le _
    | succ k ih => exact ih.trans_lt (hlt k (p k))
  -- the union of the finite sequences
  have hx (n : ℕ) : ∃ ξ, (p (n + 1)).s[n]? = some ξ :=
    ⟨_, List.getElem?_eq_getElem (hlen (n + 1))⟩
  choose x hx using hx
  have hxp {n k : ℕ} (hn : n < (p k).s.length) : (p k).s[n]? = some (x n) := by
    rcases le_total k (n + 1) with h | h
    · rw [← (hmono h).seq n hn, hx]
    · rw [(hmono h).seq n (hlen (n + 1)), hx]
  -- the code of the bits
  have hF : (⋃ k, ((p k).F : Set (Set Pt))).Countable :=
    countable_iUnion fun k => (p k).F.countable_toSet
  have hk (B : Set Pt) : ∃ k, B ∈ ⋃ k, ((p k).F : Set (Set Pt)) → B ∈ (p k).F := by
    by_cases h : B ∈ ⋃ k, ((p k).F : Set (Set Pt))
    · exact (mem_iUnion.mp h).imp fun k hk _ => hk
    · exact ⟨0, fun h' => (h h').elim⟩
  choose κ hκ using hk
  obtain ⟨c, hc⟩ := exists_code hF fun B => ((p (κ B)).σ B, false)
  have hcσ {k : ℕ} {B : Set Pt} (hB : B ∈ (p k).F) : (val c B).1 = (p k).σ B := by
    have hB' : B ∈ ⋃ k, ((p k).F : Set (Set Pt)) := mem_iUnion.mpr ⟨k, hB⟩
    rw [hc B hB']
    change (p (κ B)).σ B = (p k).σ B
    rcases le_total k (κ B) with h | h
    · exact (hmono h).bits B hB
    · exact ((hmono h).bits B (hκ B hB')).symm
  -- the isolated point
  obtain ⟨d, hd, hdH⟩ : ∃ d ∈ data ⁻¹' {(x, c)}, d ∉ ⋃ k, H k (p k) := by
    by_contra! h
    exact not_countable_data (x, c) ((countable_iUnion fun k => (hH k (p k)).countable).mono h)
  have hd : data d = (x, c) := hd
  have hob (k : ℕ) : Obeys (p k).F (p k) d := by
    have hbits (B : Set Pt) (hB : B ∈ (p k).F) : (val (data d).2 B).1 = (p k).σ B := by
      rw [hd]
      exact hcσ hB
    refine ⟨fun n hn => ?_, fun n hn => ?_, hbits, fun B hB j hj => ?_⟩
    · rw [hxp hn, term, hd]
    · rw [hd]
      exact (hmono (le_max_left k (n + 1))).new n hn _
        (hxp ((Nat.lt_succ_self n).trans_le ((le_max_right k (n + 1)).trans (hlen _))))
    · rw [lab_pt, hbits B hB]
      exact app_of_lt hj
  have hdO : pt d ∈ ⋂ k, O k := mem_iInter.mpr fun k =>
    hin k (p k) d (hp k ▸ hob (k + 1)) fun h => hdH (mem_iUnion.mpr ⟨k, h⟩)
  rw [← hOe] at hdO
  obtain ⟨t, ht⟩ := hdO
  cases ht

/-- There is a normal space in which all Borel sets are Baire sets and which is not perfectly
normal. -/
theorem op0128 : PearlTopologyProceedings1.PearlNewClassicBaloghNormalBorelEqBaireNotPerf := by
  classical
  refine ⟨Pos, inferInstance, inferInstance, inferInstance, fun h =>
    not_isGδ (h.closed_gdelta isClosed_range_node), ?_⟩
  have key (𝒢 : Set (Set Pos)) (h𝒢 : ∀ U, IsClopen U → U ∈ 𝒢) (S : Set Pos) :
      S ∈ PearlTopologyProceedings1.SigmaAlgebraGeneratedBy 𝒢 := by
    intro 𝒮 h1 h2 h3
    have hS := measurableSet S
    induction S, hS using MeasurableSpace.generateFrom_induction with
    | hC U hU _ => exact h1 (h𝒢 U hU)
    | empty => exact h1 (h𝒢 ∅ isClopen_empty)
    | compl U _ hU => exact h2 U hU
    | iUnion A _ hA => exact h3 A hA
  refine Set.ext fun S => iff_of_true (key _ (fun U hU => hU.isClosed) S) (key _ (fun U hU => ?_) S)
  refine ⟨⟨Uᶜ.indicator 1, hU.compl.continuous_indicator continuous_one⟩, ?_⟩
  ext x
  by_cases h : x ∈ U <;> simp [h]

end TopologyByExample.OpenProblems.Resolved.BaireNormal
