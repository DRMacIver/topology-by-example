/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.CodeRead
public import TopologyByExample.Forcing.UnseparatedSteps.NodeChoice
public import TopologyByExample.Forcing.UnseparatedSteps.StepFusion

/-!
# Steps which put a member of a given set into a named set

Consider a state of the fusion for the forcing which codes a set. Its condition belongs to a
countable elementary submodel `N` and reads a name for a set of natural numbers continuously. Let
`H` be a set which meets all sets in `N` that meet all rows of a relation whose rows have at most
two members. We find a step after which the condition puts a member of `H` into the named set. The
new condition is the restriction of the old one to a node, so it belongs to `N`. The node is chosen
with a second submodel, which contains the enumeration of the sets in `N`, and with a light set
which catches the sequences of the second submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable
open RowHitting
open scoped ENNReal

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {θ N P θ' N' q H : ZFSet.{u}} {κ : Type*} {x : κ → ℕ → Bool} {Y : Set κ} {S : Set Str}
  {z z' : ℕ → ℕ → Bool} {f e e' f₂ : ℕ → Prop} {b R : Set ℕ}

/-- The initial segments of finitely many points form a thin set which belongs to the submodel. -/
private theorem exists_thin {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) (z : ℕ → ℕ → Bool) (k : ℕ)
    {J : Set ℕ} (hJ : ∀ j ∈ J, j < k ∧ Ar 𝒩 fun i ↦ z j i = true) :
    ∃ X ∈ 𝒩, (∀ n ≥ k, Thin (strings X) n) ∧ ∀ j ∈ J, ∀ m, seg (z j) m ∈ strings X := by
  have hfin : J.Finite := (Set.finite_lt_nat k).subset fun j hj ↦ (hJ j hj).1
  have h1 : Ar 𝒩 fun v : Str ↦ ∀ j ∈ J, ¬ v = seg (z j) v.length := by
    refine ar_forall_finite h𝒩 hfin fun j hj ↦ ?_
    have h2 : Ar 𝒩 fun p : ℕ × ℕ ↦ z j p.2 = true := (hJ j hj).2.comp h𝒩 .snd
    have h3 : Ar 𝒩 fun v : Str ↦ v = seg (z j) v.length :=
      (ar_seg h𝒩 (z := fun _ ↦ z j) h2).comp h𝒩 (f := fun v : Str ↦ (0, v))
        (Primrec.pair (.const 0) .id)
    arith h𝒩 [h3]
  obtain ⟨Q, hQ, hQv⟩ : ∃ Q : Str → Prop, Ar 𝒩 Q ∧
      ∀ v, (∀ j ∈ J, ¬ v = seg (z j) v.length) ↔ Q v := ⟨_, h1, fun _ ↦ Iff.rfl⟩
  have h2 : Ar 𝒩 fun n : ℕ ↦ ∃ v : Str, encode v = n ∧ ¬ Q v := by arith h𝒩 [hQ]
  have hX (v : Str) : v ∈ strings {n | ∃ v : Str, encode v = n ∧ ¬ Q v} ↔
      ∃ j ∈ J, v = seg (z j) v.length := by
    constructor
    · rintro ⟨w, hw, h⟩
      obtain rfl := encode_injective hw
      rw [← hQv] at h
      push Not at h
      exact h
    · rintro ⟨j, hj, h⟩
      exact ⟨v, rfl, fun h3 ↦ (hQv v).mpr h3 j hj h⟩
  refine ⟨_, mem_of_ar h2, fun n hn m hm ↦ ?_, fun j hj m ↦ (hX _).mpr ⟨j, hj, by rw [length_seg]⟩⟩
  refine ⟨(List.range k).map fun j ↦ seg (z j) (len m), by simpa using hn.trans hm, ?_⟩
  intro v hv hl
  obtain ⟨j, hj, h⟩ := (hX v).mp hv
  exact List.mem_map.mpr ⟨j, List.mem_range.mpr (hJ j hj).1, by rw [← hl, ← h]⟩

/-- The set of all terms of `u` from the level of `t` on. -/
private def path (t u : Seq) : Set Str := {v | ∃ m : ℕ, t.length ≤ m ∧ u[m]? = some v}

private theorem ar_path {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {t u : ℕ → Seq}
    (ht : Ar 𝒩 fun p : ℕ × Seq ↦ t p.1 = p.2) (hu : Ar 𝒩 fun p : ℕ × Seq ↦ u p.1 = p.2) :
    Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ path (t p.1) (u p.1) := by
  obtain ⟨A, hA, hAt⟩ : ∃ Q : ℕ × Seq → Prop, Ar 𝒩 Q ∧ ∀ i s, t i = s ↔ Q (i, s) :=
    ⟨_, ht, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨B, hB, hBu⟩ : ∃ Q : ℕ × Seq → Prop, Ar 𝒩 Q ∧ ∀ i s, u i = s ↔ Q (i, s) :=
    ⟨_, hu, fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒩 fun p : ℕ × Str ↦ ∃ r s : Seq, A (p.1, r) ∧ B (p.1, s) ∧
      ∃ m : ℕ, r.length ≤ m ∧ s[m]? = some p.2 := by arith h𝒩 [hA, hB]
  refine this.of_iff fun ⟨a, v⟩ ↦ ?_
  simp only [← hAt, ← hBu]
  exact ⟨fun ⟨_, _, h1, h2, h3⟩ ↦ h1 ▸ h2 ▸ h3, fun h ↦ ⟨_, _, rfl, rfl, h⟩⟩

private theorem ar_path_const {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) (t u : Seq) :
    Ar 𝒩 fun v : Str ↦ v ∈ path t u := by
  have : Ar 𝒩 fun v : Str ↦ ∃ m : ℕ, t.length ≤ m ∧ u[m]? = some v := by arith h𝒩
  exact this

omit [TransitiveModel V] [TransitiveModel W] in
/-- The first points of the second sequence are kept at all big nodes from some level on. -/
private theorem exists_keep {F : Set ℕ} {𝒱 : Set (Set ℕ)} (hc : IsCond 𝒱 x Y (treeOf F))
    (hcode : ∀ j, e j → ∃ l ∈ Y, x l = z' j) (k : ℕ) : ∃ n, ∀ j < k, e j → ∀ r ∈ treeOf F,
      n ≤ r.length → Big (treeOf F) r → r ++ [lab (z' j) r.length] ∈ treeOf F := by
  induction k with
  | zero => exact ⟨0, fun j hj ↦ absurd hj (Nat.not_lt_zero j)⟩
  | succ k ih =>
    obtain ⟨n, hn⟩ := ih
    by_cases hk : e k
    · obtain ⟨l, hl, hlz⟩ := hcode k hk
      obtain ⟨n', hn'⟩ := hc.on l hl
      refine ⟨max n n', fun j hj hej r hr hl hb ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
      · exact hn j hj hej r hr (le_trans (le_max_left ..) hl) hb
      · exact hlz ▸ hn' r hr (le_trans (le_max_right ..) hl) hb
    · refine ⟨n, fun j hj hej ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
      · exact hn j hj hej
      · exact (hk hej).elim

/-- Restricting the condition of a state to a big node above its node is a step, if the terms on the
path to the node are as required and no new point is treated. -/
private theorem stepTo_cut (hP : IsCodes V W x Y P) {k : ℕ} {s : CodeState}
    (hs : CodeCarries V P S z f b k s) (hfk : ¬ f k) {u : Seq} (hu : u ∈ treeOf (row b s.1))
    (hsu : s.2.2 <+: u) (hb : Big (treeOf (row b s.1)) u)
    (hterm : ∀ (n : ℕ) (v : Str), s.2.2.length ≤ n → u[n]? = some v →
      v ∈ S ∧ ∀ j < k, f j → v ≠ lab (z j) n)
    (hkeep : ∀ j < k, e j → u ++ [lab (z' j) u.length] ∈ treeOf (row b s.1)) {c : ℕ}
    (hcu : row b c = cut (row b s.1) u) : StepTo V P S z z' f e b k s c s.2.1 u := by
  have hcF : treeOf (row b c) = restrict (treeOf (row b s.1)) u := by rw [hcu, treeOf_cut]
  have hap (v : Str) : u ++ [v] ∈ treeOf (row b c) ↔ u ++ [v] ∈ treeOf (row b s.1) := by
    rw [hcF, append_mem_restrict List.prefix_rfl]
  refine ⟨hcu ▸ cut_subset _ _, hsu, ?_, fun w hw ↦ ⟨hcu ▸ hP.cut_mem hs.mem hu, hs.light, hs.small,
    fun r hr hl v ↦ ?_, hw, fun v hv hl ↦ hs.sub v hv ?_, fun v hv hl j hj hfj ↦ ?_⟩, hterm,
    fun v hv hn ↦ ?_, fun j hj hej ↦ (hap _).mpr (hkeep j hj hej)⟩
  · rw [hcF, big_restrict List.prefix_rfl]
    exact hb
  · rw [hcF] at hr ⊢
    simp only [List.length_append, List.length_singleton] at hl
    have hur := le_of_mem_restrict hr (by omega)
    rw [append_mem_restrict hur, big_restrict hur]
    exact hs.within r hr.1 (hsu.length_le.trans hur.length_le) v
  · exact le_trans (hsu.length_le.trans (by simp)) hl
  · have hj' : j < k := lt_of_le_of_ne (Nat.lt_succ_iff.mp hj) fun h ↦ hfk (h ▸ hfj)
    exact hs.free v hv (le_trans (hsu.length_le.trans (by simp)) hl) j hj' hfj
  · have hvE := subset_plus _ ((hs.within u hu hsu.length_le v).2 hb hv fun h ↦ hn ((hap v).mpr h))
    have hl : s.2.2.length ≤ v.length := by
      rw [hv]
      exact hsu.length_le.trans (le_len _).le
    refine ⟨hs.sub v hvE hl, fun j hj hfj he ↦ hs.free v hvE hl j hj hfj ?_⟩
    rw [hv]
    exact he

/-- **A step which puts a member of `H` into the named set.** The relation `R` says when a node of
the condition puts a number into the named set. -/
theorem CodeCarries.exists_stepTo_hit (hm : ArithModel W θ N)
    (hPW : powersetIn W ZFSet.omega ∈ N) (hP : IsCodes V W x Y P)
    (h : Lists V W N P x Y S z z' f e e' b) (hm' : ArithModel W θ' N') (hb : b ∈ reals N')
    (hcat : Catches V (reals N') S z f₂) {k : ℕ} {s : CodeState}
    (hs : CodeCarries V P S z f b k s) (hfk : ¬ f k)
    (hfar : ∀ j < k, f j → f₂ j ∨ Ar (reals N') fun i ↦ z j i = true) (hR : R ∈ reals N)
    (hpair : ∀ m : ℕ, ∃ i₀ i₁ : ℕ, ∀ i : ℕ, ZFSet.pair (zfNat m) (zfNat i) ∈ q → i = i₀ ∨ i = i₁)
    (hread : ∀ m : ℕ, ∃ p : ℕ, ∀ r ∈ treeOf (row b s.1), p ≤ r.length → ∃ i : ℕ,
      ZFSet.pair (zfNat m) (zfNat i) ∈ q ∧ Nat.pair (encode r) i ∈ R)
    (hdown : ∀ r ∈ treeOf (row b s.1), ∀ r' ∈ treeOf (row b s.1), r <+: r' → ∀ i,
      Nat.pair (encode r) i ∈ R → Nat.pair (encode r') i ∈ R)
    (hH : ∀ B ∈ N, MeetsSet q B → ∃ i ∈ B, i ∈ H)
    (hRH : Ar (reals N') fun r : Seq ↦ ∃ i : ℕ, zfNat i ∈ H ∧ Nat.pair (encode r) i ∈ R) :
    ∃ c a u, StepTo V P S z z' f e b k s c a u ∧ row b c = cut (row b s.1) u ∧
      ∃ i : ℕ, zfNat i ∈ H ∧ Nat.pair (encode u) i ∈ R := by
  have hA := hm.arithClosed
  have hA' := hm'.arithClosed
  have hAV := arithClosed_reals (V := V)
  have hcG := ((hP.mem _).mp hs.mem).2.2
  have hG := (h.rows _).mpr ⟨s.1, rfl⟩
  have hE := (h.rows _).mpr ⟨s.2.1, rfl⟩
  have hG' := row_mem hA' hb s.1
  have hE' := row_mem hA' hb s.2.1
  have hsel {α : Type} [Primcodable α] {G : Set ℕ} (hG : G ∈ reals N') {g : α → ℕ}
      (hg : Primrec g) : Ar (reals N') fun a ↦ g a ∈ G := by
    have h1 : Ar (reals N') fun n : ℕ ↦ n ∈ G := by simpa [Ar] using hG
    exact h1.comp hA' hg
  -- the walks
  have hw := ar_walk hA' (T := fun _ : ℕ ↦ treeOf (row b s.1)) (E := fun _ : ℕ ↦
    strings (row b s.2.1)) (hsel hG' (g := fun p : ℕ × Seq ↦ encode p.2)
      (Primrec.encode.comp .snd)) (hsel hE' (g := fun p : ℕ × Str ↦ encode p.2)
        (Primrec.encode.comp .snd))
  obtain ⟨Q, hQ, hQw⟩ : ∃ Q : ℕ × Seq × Seq → Prop, Ar (reals N') Q ∧ ∀ i r t,
    IsWalk (treeOf (row b s.1)) (strings (row b s.2.1)) r t ↔ Q (i, r, t) :=
      ⟨_, hw, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨n₀, hn₀⟩ := exists_level hs.small 2
  obtain ⟨n₁, hn₁⟩ := exists_keep hcG h.code k
  let M := n₀ + n₁ + k + 1
  have hQR : Ar (reals N') fun p : ℕ × Seq ↦ Q (0, s.2.2, p.2) ∧
      p.2.length = s.2.2.length + (p.1 + M) := by arith hA' [hQ]
  obtain ⟨t, ht, htR⟩ := exists_fun hA' (R := fun i t ↦ IsWalk (treeOf (row b s.1))
    (strings (row b s.2.1)) s.2.2 t ∧ t.length = s.2.2.length + (i + M)) (hQR.of_iff fun p ↦ by
      rw [← hQw]) fun i ↦ by
    obtain ⟨t, -, h1, h2⟩ := hcG.exists_walk hs.within hs.node le_rfl
      (Nat.le_add_right s.2.2.length (i + M))
    exact ⟨t, h1, h2⟩
  have htG (i : ℕ) : t i ∈ treeOf (row b s.1) := (htR i).1.mem hs.node
  have htl (i : ℕ) : i + M ≤ (t i).length := by rw [(htR i).2]; omega
  have hst (i : ℕ) : s.2.2.length ≤ (t i).length := (htR i).1.1.length_le
  -- the points of the first sequence which belong to the second submodel
  obtain ⟨X, hX, hXt, hXz⟩ := exists_thin hA' z k (J := {j | j < k ∧ Ar (reals N') fun i ↦
    z j i = true}) fun _ h ↦ h
  have hXW : X ∈ reals W := hm'.model.trans hX
  -- the nodes
  have hbig : Ar (reals N') fun r : Seq ↦ Big (treeOf (row b s.1)) r := by
    have h1 : Ar (reals N') fun r : Seq ↦ r ∈ treeOf (row b s.1) :=
      hsel hG' (g := fun r : Seq ↦ encode r) Primrec.encode
    unfold Big
    obtain ⟨A, hAA, h2⟩ : ∃ A : Seq → Prop, Ar (reals N') A ∧
      ∀ r, r ∈ treeOf (row b s.1) ↔ A r := ⟨_, h1, fun _ ↦ Iff.rfl⟩
    simp only [h2]
    arith hA' [hAA]
  have hnode : Ar (reals N') fun p : ℕ × Seq ↦ p.2 ∈ treeOf (row b s.1) ∧ t p.1 <+: p.2 ∧
      Big (treeOf (row b s.1)) p.2 ∧
      Clear (strings X \ strings (row b s.2.1)) (t p.1).length p.2 ∧
      ∃ i : ℕ, zfNat i ∈ H ∧ Nat.pair (encode p.2) i ∈ R := by
    obtain ⟨A, hAA, hAt⟩ : ∃ Q : ℕ × Seq → Prop, Ar (reals N') Q ∧ ∀ i s, t i = s ↔ Q (i, s) :=
      ⟨_, ht, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨B, hB, hBb⟩ : ∃ Q : Seq → Prop, Ar (reals N') Q ∧
      ∀ r, Big (treeOf (row b s.1)) r ↔ Q r := ⟨_, hbig, fun _ ↦ Iff.rfl⟩
    obtain ⟨C, hC, hCR⟩ : ∃ Q : Seq → Prop, Ar (reals N') Q ∧
      ∀ r : Seq, (∃ i : ℕ, zfNat i ∈ H ∧ Nat.pair (encode r) i ∈ R) ↔ Q r :=
        ⟨_, hRH, fun _ ↦ Iff.rfl⟩
    have h1 := hsel hG' (g := fun r : Seq ↦ encode r) Primrec.encode
    have h2 := hsel hE' (g := fun r : Str ↦ encode r) Primrec.encode
    have h3 := hsel hX (g := fun r : Str ↦ encode r) Primrec.encode
    have : Ar (reals N') fun p : ℕ × Seq ↦ encode p.2 ∈ row b s.1 ∧ ∃ r : Seq, A (p.1, r) ∧
        r <+: p.2 ∧ B p.2 ∧ (∀ m : ℕ, r.length ≤ m → ∀ v : Str, p.2[m]? = some v →
          ¬ (encode v ∈ X ∧ ¬ encode v ∈ row b s.2.1)) ∧ C p.2 := by
      arith hA' [hAA, hB, hC, h1, h2, h3]
    refine this.of_iff fun ⟨i, r⟩ ↦ ?_
    simp only [← hAt, ← hBb, ← hCR, exists_eq_left']
    rfl
  obtain ⟨u, hu, huR⟩ := exists_fun hA' (R := fun i r ↦ r ∈ treeOf (row b s.1) ∧ t i <+: r ∧
    Big (treeOf (row b s.1)) r ∧ Clear (strings X \ strings (row b s.2.1)) (t i).length r ∧
      ∃ i : ℕ, zfNat i ∈ H ∧ Nat.pair (encode r) i ∈ R) hnode fun i ↦ by
    have hil := htl i
    exact exists_hit_node hm hPW hG hE hR hcG (fun r hr hl ↦ hs.within r hr ((hst i).trans hl))
      (by omega) (fun j hj ↦ hn₀ _ ((show n₀ ≤ j by omega).trans (le_len j).le)) (htG i) hpair
      hread hdown hH hXW (hXt _ (by omega))
  -- the second light set contains one of the paths
  obtain ⟨i, -, hiS, hif⟩ := hcat (fun i ↦ path (t i) (u i)) (ar_path hA' ht hu)
    (fun i ↦ ar_path_const hAV _ _) (fun i ↦ weight_path_le hcG (huR i).1
      ((Nat.le_add_right i M).trans (htl i))) 0 k
  obtain ⟨huG, htu, hub, hucl, huH⟩ := huR i
  have hil := htl i
  obtain ⟨c, hc⟩ := (h.rows _).mp (show cut (row b s.1) (u i) ∈ reals N from by
    have h1 : Ar (reals N) fun p : ℕ × ℕ ↦ p.2 ∈ row b s.1 := by
      have h2 : Ar (reals N) fun n : ℕ ↦ n ∈ row b s.1 := by simpa [Ar] using hG
      exact h2.comp hA .snd
    exact mem_of_ar ((ar_cut hA (F := fun _ : ℕ ↦ row b s.1) h1).comp hA
      (f := fun n : ℕ ↦ ((0, u i), n)) (Primrec.pair (.const _) .id)))
  refine ⟨c, s.2.1, u i, stepTo_cut hP hs hfk huG ((htR i).1.1.trans htu) hub (fun n v hn hv ↦ ?_)
    (fun j hj hej ↦ hn₁ j hj hej _ huG ?_ hub) hc, hc, huH⟩
  swap
  · have := htu.length_le
    omega
  have hvl := hcG.length_term huG hv
  have hvs : s.2.2.length ≤ v.length := by
    rw [hvl]
    exact hn.trans (le_len n).le
  rcases Nat.lt_or_ge n (t i).length with h1 | h1
  · have h2 : (t i)[n]? = some v := by
      obtain ⟨r, hr⟩ := htu
      rwa [← hr, List.getElem?_append_left h1] at hv
    have h3 := (htR i).1.term hn h2
    refine ⟨hs.sub v h3 hvs, fun j hj hfj he ↦ hs.free v h3 hvs j hj hfj ?_⟩
    rw [hvl]
    exact he
  · refine ⟨hiS ⟨n, h1, hv⟩, fun j hj hfj he ↦ ?_⟩
    rcases hfar j hj hfj with h2 | h2
    · exact hif j hj h2 v ⟨n, h1, hv⟩ _ he
    · have h3 : v ∈ strings (row b s.2.1) := by
        by_contra h3
        exact hucl n h1 v hv ⟨he ▸ hXz j ⟨hj, h2⟩ _, h3⟩
      refine hs.free v (subset_plus _ h3) hvs j hj hfj ?_
      rw [hvl]
      exact he

end TopologyByExample.Forcing.RandomGuess
