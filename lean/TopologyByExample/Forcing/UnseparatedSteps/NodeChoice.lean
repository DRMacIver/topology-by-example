/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.CodeStep
public import TopologyByExample.Forcing.SouslinFree.Countable.Iterand
import TopologyByExample.Forcing.Arithmetic.Submodel

/-!
# Nodes which put a member of a given set into a named set

Let `F` be a condition of the forcing which codes a set, in a countable elementary submodel `N`, and
let `E` be a light set which contains its exceptions. Suppose that `F` reads a name for a set of
natural numbers continuously, and that this set meets all rows of a relation whose rows have at most
two members. Let `H` be a set which meets all sets in `N` that meet all rows, and let `Z` be a set
with at most `j` strings at each level `j`. The set `Z` need not belong to `N`. Then above each long
node of `F` there is a node which puts a member of `H` into the named set, such that no string on
the path to this node belongs to `Z` but not to `E`.

For consider the numbers which can be put into the named set above the given node for every `Z`. If
neither member of a row had this property, then we could avoid two sets `Z` at the same time.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable
open RowHitting
open scoped ENNReal

variable {𝒱 : Set (Set ℕ)} {κ : Type*} {x : κ → ℕ → Bool} {Y : Set κ} {T : Set Seq}
  {E B Z : Set Str} {n k : ℕ} {s t : Seq}

/-- No term of the sequence from the place `n` on belongs to `B`. -/
@[expose] def Clear (B : Set Str) (n : ℕ) (s : Seq) : Prop :=
  ∀ m : ℕ, n ≤ m → ∀ v : Str, s[m]? = some v → v ∉ B

/-- From the level `n` on the set has at most `j` strings at the level `j`. -/
@[expose] def Thin (Z : Set Str) (n : ℕ) : Prop :=
  ∀ j : ℕ, n ≤ j → ∃ L : List Str, L.length ≤ j ∧ ∀ v : Str, v ∈ Z → v.length = len j → v ∈ L

/-- Short sequences are clear. -/
theorem clear_of_length (h : s.length ≤ n) : Clear B n s := fun m hm v hv ↦ by
  rw [List.getElem?_eq_none (h.trans hm)] at hv
  cases hv

/-- Adding a term. -/
theorem Clear.append (h : Clear B n s) {v : Str} (hv : v ∉ B) : Clear B n (s ++ [v]) := by
  intro m hm w hw
  rcases Nat.lt_trichotomy m s.length with h1 | rfl | h1
  · rw [List.getElem?_append_left h1] at hw
    exact h m hm w hw
  · obtain rfl : v = w := by simpa using hw
    exact hv
  · rw [List.getElem?_eq_none (by simp; omega)] at hw
    cases hw

/-- Finitely many strings of the same length have a small weight. -/
theorem weight_list_le (L : List Str) (l : ℕ) :
    weight {v | v ∈ L ∧ v.length = l} ≤ L.length * 2⁻¹ ^ l := by
  induction L with
  | nil => simp [weight]
  | cons w L ih =>
    have h1 : {v | v ∈ w :: L ∧ v.length = l} ⊆ {v | v = w ∧ v.length = l} ∪
        {v | v ∈ L ∧ v.length = l} := by
      rintro v ⟨hv, hl⟩
      rcases List.mem_cons.mp hv with h | h
      · exact .inl ⟨h, hl⟩
      · exact .inr ⟨h, hl⟩
    have h2 : weight {v | v = w ∧ v.length = l} ≤ 2⁻¹ ^ l := by
      by_cases hw : w.length = l
      · have h3 : {v | v = w ∧ v.length = l} ⊆ {w} := by
          rintro v ⟨h, -⟩
          exact h
        refine (weight_mono h3).trans ?_
        rw [weight_singleton, hw]
      · have h3 : {v | v = w ∧ v.length = l} ⊆ ∅ := fun v hv ↦ hw (hv.1 ▸ hv.2)
        exact (weight_mono h3).trans (by simp [weight])
    refine (weight_mono h1).trans ((weight_union_le _ _).trans ((add_le_add h2 ih).trans ?_))
    rw [List.length_cons, Nat.cast_add, Nat.cast_one, add_mul, one_mul, add_comm]

/-- Some string at a level belongs neither to a light set nor to a short list. -/
theorem exists_outside {j : ℕ} (hj : 1 ≤ j)
    (hE : weight {v | v ∈ E ∧ v.length = len j} ≤ 2⁻¹ ^ 2) {L : List Str} (hL : L.length ≤ 2 * j) :
    ∃ v : Str, v.length = len j ∧ v ∉ E ∧ v ∉ L := by
  by_contra! hc
  have h1 : {v : Str | v.length = len j} ⊆ {v | v ∈ E ∧ v.length = len j} ∪
      {v | v ∈ L ∧ v.length = len j} := fun v hv ↦ by
    by_cases h : v ∈ E
    · exact .inl ⟨h, hv⟩
    · exact .inr ⟨hc v hv h, hv⟩
  have h2 : 2 * j + 2 ≤ len j := by
    unfold len
    nlinarith
  obtain ⟨a, ha⟩ := Nat.exists_eq_add_of_le h2
  have h3 : (L.length : ℝ≥0∞) * 2⁻¹ ^ len j ≤ 2⁻¹ ^ 2 := by
    have h4 : L.length ≤ 2 ^ (2 * j + a) :=
      hL.trans ((Nat.le_add_right _ _).trans (Nat.lt_two_pow_self).le)
    have h5 : (L.length : ℝ≥0∞) ≤ 2 ^ (2 * j + a) := by exact_mod_cast h4
    refine (mul_le_mul_left h5 _).trans (le_of_eq ?_)
    rw [ha, show 2 * j + 2 + a = 2 * j + a + 2 by omega, pow_add (2⁻¹ : ℝ≥0∞) (2 * j + a) 2,
      ← mul_assoc, ← mul_pow, ENNReal.mul_inv_cancel (by simp) (by simp), one_pow, one_mul]
  have h4 := (weight_level (len j)).symm.le.trans ((weight_mono h1).trans
    ((weight_union_le _ _).trans (add_le_add hE ((weight_list_le L _).trans h3))))
  have h5 : (2⁻¹ : ℝ≥0∞) ^ 2 + 2⁻¹ ^ 2 = 2⁻¹ := by
    rw [pow_two, ← mul_add, ENNReal.inv_two_add_inv_two, mul_one]
  rw [h5] at h4
  exact absurd h4 (by simp)

namespace IsCond

/-- Every node has a successor. -/
theorem exists_succ (h : IsCond 𝒱 x Y T) (hs : s ∈ T) : ∃ v, s ++ [v] ∈ T := by
  obtain ⟨r, hr, ⟨u, rfl⟩, hl⟩ := h.exists_length hs (s.length + 1)
  cases u with
  | nil => simp at hl
  | cons w u => exact ⟨w, h.mem_of_prefix hr ⟨u, by simp⟩⟩

/-- Above a long node there are arbitrarily long nodes which avoid all strings of a small set
outside the light set of the condition. -/
theorem exists_clear (h : IsCond 𝒱 x Y T) (hE : Within T E t.length) (ht1 : 1 ≤ t.length)
    (hw : ∀ j ≥ t.length, weight {v | v ∈ E ∧ v.length = len j} ≤ 2⁻¹ ^ 2)
    (hB : ∀ j ≥ t.length, ∃ L : List Str, L.length ≤ 2 * j ∧
      ∀ v ∈ B, v.length = len j → v ∈ L) (ht : t ∈ T) (m : ℕ) :
    ∃ s ∈ T, t <+: s ∧ m ≤ s.length ∧ Clear (B \ E) t.length s := by
  induction m with
  | zero => exact ⟨t, ht, List.prefix_rfl, Nat.zero_le _, clear_of_length le_rfl⟩
  | succ m ih =>
    obtain ⟨s, hs, hts, hm, hc⟩ := ih
    have hl := hts.length_le
    obtain ⟨v, hv, hvB⟩ : ∃ v, s ++ [v] ∈ T ∧ v ∉ B \ E := by
      by_cases hb : Big T s
      · obtain ⟨L, hL, hLB⟩ := hB _ hl
        obtain ⟨v, hv, hvE, hvL⟩ := exists_outside (ht1.trans hl) (hw _ hl) hL
        refine ⟨v, ?_, fun h1 ↦ hvL (hLB v h1.1 hv)⟩
        by_contra h1
        exact hvE ((hE s hs hl v).2 hb hv h1)
      · obtain ⟨v, hv⟩ := h.exists_succ hs
        exact ⟨v, hv, fun h1 ↦ h1.2 ((hE s hs hl v).1 hb hv)⟩
    exact ⟨_, hv, hts.trans (List.prefix_append ..), by simpa using hm, hc.append hvB⟩

/-- Clear nodes have clear big nodes above them. -/
theorem exists_clear_big (h : IsCond 𝒱 x Y T) (hE : Within T E n) (hs : s ∈ T)
    (hn : n ≤ s.length) (hc : Clear (B \ E) k s) :
    ∃ r ∈ T, s <+: r ∧ Big T r ∧ Clear (B \ E) k r := by
  obtain ⟨r, hr, ⟨u, rfl⟩, hb⟩ := h.big s hs
  induction u generalizing s with
  | nil => exact ⟨s, hs, List.prefix_rfl, by simpa using hb, hc⟩
  | cons w u ih =>
    by_cases hbs : Big T s
    · exact ⟨s, hs, List.prefix_rfl, hbs, hc⟩
    · have hw : s ++ [w] ∈ T := h.mem_of_prefix hr ⟨u, by simp⟩
      obtain ⟨r, h1, h2, h3⟩ := ih hw (by simp; omega)
        (hc.append fun h1 ↦ h1.2 ((hE s hs hn w).1 hbs hw)) (by simpa using hr) (by simpa using hb)
      exact ⟨r, h1, (List.prefix_append ..).trans h2, h3⟩

/-- **One member of a pair can be reached for every small set.** -/
theorem reaches_pair (h : IsCond 𝒱 x Y T) (hE : Within T E t.length) (ht1 : 1 ≤ t.length)
    (hw : ∀ j ≥ t.length, weight {v | v ∈ E ∧ v.length = len j} ≤ 2⁻¹ ^ 2) (ht : t ∈ T)
    {Hi : Seq → ℕ → Prop} {i₀ i₁ p : ℕ} (hr : ∀ s ∈ T, p ≤ s.length → Hi s i₀ ∨ Hi s i₁)
    {𝒵 : Set (Set Str)} :
    (∀ Z ∈ 𝒵, Thin Z t.length → ∃ s ∈ T, t <+: s ∧ Clear (Z \ E) t.length s ∧ Hi s i₀) ∨
      ∀ Z ∈ 𝒵, Thin Z t.length → ∃ s ∈ T, t <+: s ∧ Clear (Z \ E) t.length s ∧ Hi s i₁ := by
  by_contra! hc
  obtain ⟨⟨Z, -, hZ, h0⟩, Z', -, hZ', h1⟩ := hc
  obtain ⟨s, hs, hts, hp, hcl⟩ := h.exists_clear (B := Z ∪ Z') hE ht1 hw (fun j hj ↦ by
    obtain ⟨L, hL, h2⟩ := hZ j hj
    obtain ⟨L', hL', h3⟩ := hZ' j hj
    refine ⟨L ++ L', by simp; omega, fun v hv hl ↦ List.mem_append.mpr ?_⟩
    exact hv.imp (h2 v · hl) (h3 v · hl)) ht p
  rcases hr s hs hp with h2 | h2
  · exact h0 s hs hts (fun m hm v hv h3 ↦ hcl m hm v hv ⟨.inl h3.1, h3.2⟩) h2
  · exact h1 s hs hts (fun m hm v hv h3 ↦ hcl m hm v hv ⟨.inr h3.1, h3.2⟩) h2

end IsCond

/-! ### The choice for a set which meets the sets in the submodel -/

/-- The number `i` can be reached above `t` while the set with code `Z` is avoided. The parameter
consists of the codes of the condition, of its light set and of the relation which says when a node
puts a number into the named set. -/
private def Reach (t : Seq) (G Z : Set ℕ) (i : ℕ) : Prop := Thin (strings Z) t.length →
  ∃ s ∈ treeOf (row G 0), t <+: s ∧ Clear (strings Z \ strings (row G 1)) t.length s ∧
    Nat.pair (encode s) i ∈ row G 2

private theorem par_reach (t : Seq) : PAr.{u} fun G Z (i : ℕ) ↦ Reach t G Z i := by
  refine PAr.of_iff (R := fun G Z (i : ℕ) ↦ (∀ j : ℕ, t.length ≤ j → ∃ L : List Str,
    L.length ≤ j ∧ ∀ v : Str, encode v ∈ Z → v.length = len j → v ∈ L) → ∃ s : Seq,
      Nat.pair 0 (encode s) ∈ G ∧ t <+: s ∧ (∀ m : ℕ, t.length ≤ m → ∀ v : Str, s[m]? = some v →
        ¬ (encode v ∈ Z ∧ ¬ Nat.pair 1 (encode v) ∈ G)) ∧
        Nat.pair 2 (Nat.pair (encode s) i) ∈ G) ?_ fun G Z i ↦ Iff.rfl
  parith [primrec_len, Primrec₂.natPair]

variable {W : Set ZFSet.{u}} [TransitiveModel W] {θ N e H : ZFSet.{u}} {F A R X : Set ℕ}

/-- **A node which puts a member of `H` into the named set.** The relation `R` says when a node puts
a number into the named set. -/
theorem exists_hit_node (hm : ArithModel W θ N) (hPW : powersetIn W ZFSet.omega ∈ N)
    (hF : F ∈ reals N) (hA : A ∈ reals N) (hR : R ∈ reals N) (hc : IsCond 𝒱 x Y (treeOf F))
    (hE : Within (treeOf F) (strings A) t.length) (ht1 : 1 ≤ t.length)
    (hw : ∀ j ≥ t.length, weight {v | v ∈ strings A ∧ v.length = len j} ≤ 2⁻¹ ^ 2)
    (ht : t ∈ treeOf F)
    (hpair : ∀ m : ℕ, ∃ i₀ i₁ : ℕ, ∀ i : ℕ, ZFSet.pair (zfNat m) (zfNat i) ∈ e → i = i₀ ∨ i = i₁)
    (hread : ∀ m : ℕ, ∃ p : ℕ, ∀ s ∈ treeOf F, p ≤ s.length → ∃ i : ℕ,
      ZFSet.pair (zfNat m) (zfNat i) ∈ e ∧ Nat.pair (encode s) i ∈ R)
    (hdown : ∀ s ∈ treeOf F, ∀ s' ∈ treeOf F, s <+: s' → ∀ i, Nat.pair (encode s) i ∈ R →
      Nat.pair (encode s') i ∈ R)
    (hH : ∀ B ∈ N, MeetsSet e B → ∃ i ∈ B, i ∈ H) (hX : X ∈ reals W)
    (hthin : Thin (strings X) t.length) :
    ∃ r ∈ treeOf F, t <+: r ∧ Big (treeOf F) r ∧
      Clear (strings X \ strings A) t.length r ∧
        ∃ i : ℕ, zfNat i ∈ H ∧ Nat.pair (encode r) i ∈ R := by
  have hne := hm.nonempty
  have hAN := hm.arithClosed
  have hω := omega_mem (M := W)
  obtain ⟨G, hG, hGr⟩ := exists_row_eq hAN (F := fun n ↦ if n = 0 then F else if n = 1 then A
    else R) (by
      have h1 := ar_mem hF
      have h2 := ar_mem hA
      have h3 := ar_mem hR
      have : Ar (reals N) fun p : ℕ × ℕ ↦ (p.1 = 0 ∧ p.2 ∈ F) ∨ (¬ p.1 = 0 ∧
          ((p.1 = 1 ∧ p.2 ∈ A) ∨ (¬ p.1 = 1 ∧ p.2 ∈ R))) := by arith hAN [h1, h2, h3]
      refine this.of_iff fun p ↦ ?_
      split_ifs with h4 h5 <;> simp [*])
  have hG0 : row G 0 = F := by simp [hGr]
  have hG1 : row G 1 = A := by simp [hGr]
  have hG2 : row G 2 = R := by simp [hGr]
  have hreach (Z : Set ℕ) (i : ℕ) : Reach t G Z i ↔ (Thin (strings Z) t.length →
      ∃ s ∈ treeOf F, t <+: s ∧ Clear (strings Z \ strings A) t.length s ∧
        Nat.pair (encode s) i ∈ R) := by
    unfold Reach
    rw [hG0, hG1, hG2]
  obtain ⟨K, hK, hKR⟩ := (par_reach.{u} t).bdef hm hG
  have hK' : BDef N fun ρ ↦ K (ρ 1) (ρ 0) := bdef_reindex hK fun | 0 => 1 | _ => 0
  have hU := hm.real (R := fun i ↦ ∀ Z ∈ powersetIn W ZFSet.omega, K i Z) (by bdef hne [hK'])
  have hUm (i : ℕ) : (∀ Z ∈ powersetIn W ZFSet.omega, K (zfNat i) Z) ↔
      ∀ Z ∈ reals W, Reach t G Z i := by
    constructor
    · exact fun h Z hZ ↦ (hKR i Z).mp (h _ ((mem_powersetIn hω).mpr ⟨hZ, natSet_subset _⟩))
    · intro h Z hZ
      obtain ⟨hZ, hZω⟩ := (mem_powersetIn hω).mp hZ
      obtain ⟨Z, rfl⟩ := exists_natSet hZω
      exact (hKR i Z).mpr (h Z hZ)
  obtain ⟨y, hy, hyH⟩ := hH _ hU ⟨natSet_subset _, fun m hm' ↦ by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
    obtain ⟨i₀, i₁, hi⟩ := hpair m
    obtain ⟨p, hp⟩ := hread m
    have key (i : ℕ) (hie : ZFSet.pair (zfNat m) (zfNat i) ∈ e) (h : ∀ Z ∈ strings '' reals W,
        Thin Z t.length → ∃ s ∈ treeOf F, t <+: s ∧ Clear (Z \ strings A) t.length s ∧
          Nat.pair (encode s) i ∈ R) : ∃ i ∈ natSet {i | ∀ Z ∈ powersetIn W ZFSet.omega,
            K (zfNat i) Z}, ZFSet.pair (zfNat m) i ∈ e :=
      ⟨_, zfNat_mem_natSet.mpr ((hUm i).mpr fun Z hZ ↦ (hreach Z i).mpr (h _ ⟨Z, hZ, rfl⟩)), hie⟩
    -- numbers outside the row are not used
    let Hi (s : Seq) (i : ℕ) : Prop :=
      ZFSet.pair (zfNat.{u} m) (zfNat i) ∈ e ∧ Nat.pair (encode s) i ∈ R
    have hthin0 : Thin (∅ : Set Str) t.length := fun j _ ↦ ⟨[], by simp, fun v hv ↦ hv.elim⟩
    have hem : (∅ : Set Str) ∈ strings '' reals W := ⟨∅, by
      have hAW := arithClosed_reals (V := W)
      have : Ar (reals W) fun n : ℕ ↦ n < 0 := by arith hAW
      exact mem_of_ar (this.of_iff fun n ↦ by simp), rfl⟩
    rcases hc.reaches_pair hE ht1 hw ht (Hi := Hi) (i₀ := i₀) (i₁ := i₁) (p := p)
      (fun s hs hl ↦ by
        obtain ⟨i, hie, hiR⟩ := hp s hs hl
        rcases hi i hie with rfl | rfl
        exacts [.inl ⟨hie, hiR⟩, .inr ⟨hie, hiR⟩]) (𝒵 := strings '' reals W) with h | h
    · obtain ⟨s, -, -, -, hie, -⟩ := h _ hem hthin0
      exact key _ hie fun Z hZ hZt ↦ (h Z hZ hZt).imp fun s hs ↦
        ⟨hs.1, hs.2.1, hs.2.2.1, hs.2.2.2.2⟩
    · obtain ⟨s, -, -, -, hie, -⟩ := h _ hem hthin0
      exact key _ hie fun Z hZ hZt ↦ (h Z hZ hZt).imp fun s hs ↦
        ⟨hs.1, hs.2.1, hs.2.2.1, hs.2.2.2.2⟩⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hy)
  obtain ⟨s, hs, hts, hcl, hsR⟩ := (hreach X i).mp ((hUm i).mp (zfNat_mem_natSet.mp hy) X hX) hthin
  obtain ⟨r, hr, hsr, hb, hcr⟩ := hc.exists_clear_big hE hs hts.length_le hcl
  exact ⟨r, hr, hts.trans hsr, hb, hcr, i, hyH, hdown s hs r hr hsr i hsR⟩

end TopologyByExample.Forcing.RandomGuess
