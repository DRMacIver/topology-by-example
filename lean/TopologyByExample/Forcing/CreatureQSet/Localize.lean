/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Proper
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.Sequence.Subtrees
import TopologyByExample.Forcing.CreatureQSet.Homogeneous
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# Localization for the poset

A function in a generic extension by the poset, with values in the sections of a relation of the
ground model with few elements, is captured by a small slalom of the ground model. For this we
find a condition in which every node `t` decides the values with index less than the length of `t`.
Then the number of possible values with index `i` is at most the number of nodes of length `i + 1`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PartitionForcing PartitionForcing.Different PPointLimit ProperIteration

section

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {G : Set ZFSet.{u}}
  {X F f : ZFSet.{u}}

/-- A table contains all entries which it contains densely often. -/
def Saturated (Q : ForcingPoset V) (X E : ZFSet.{u}) : Prop :=
  ∀ s ∈ Q.P, ∀ n ∈ ZFSet.omega.{u}, ∀ x ∈ X, (∀ r, Q.Le r s → ∃ r', Q.Le r' r ∧
    ZFSet.pair r' (ZFSet.pair n x) ∈ E) → ZFSet.pair s (ZFSet.pair n x) ∈ E

/-- Every function in a generic extension has a saturated table, whose entries belong to a given
set of the model which contains the function. -/
theorem exists_saturated_table (hG : IsGeneric Q G) (hX : X ∈ V) (hF : F ∈ V)
    (hf : f ∈ genericExtension V Q.P G) (hfun : ZFSet.IsFunc ZFSet.omega X f) (hfF : f ⊆ F) :
    ∃ p ∈ G, ∃ E, Table Q p X E ∧ (∀ s ∈ G, ∀ a, ZFSet.pair s a ∈ E → a ∈ f) ∧
      (∀ s a, ZFSet.pair s a ∈ E → a ∈ F) ∧ Saturated Q X E := by
  obtain ⟨p₀, hp₀, D, hD, hs⟩ := exists_table hG hX hf hfun
  have hDV := hD.mem
  have hP := Q.P_mem
  have hle := definable_le Q
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  -- The entries which belong to the set `F`.
  let B (s n x : ZFSet.{u}) : Prop := ZFSet.pair s (ZFSet.pair n x) ∈ D ∧ ZFSet.pair n x ∈ F
  have hB : Definable3 V B := by unfold B; zfdef
  have hBd {s t n x} (h : B s n x) (ht : Q.Le t s) : B t n x := ⟨hD.down _ _ _ _ h.1 ht, h.2⟩
  let E := ZFSet.pairSep (fun s a ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ x ∈ X, a = ZFSet.pair n x ∧
    ∀ r ∈ Q.P, Q.Le r s → ∃ r' ∈ Q.P, Q.Le r' r ∧ B r' n x) Q.P (ZFSet.prod ZFSet.omega X)
  have hE {s n x : ZFSet.{u}} : ZFSet.pair s (ZFSet.pair n x) ∈ E ↔ s ∈ Q.P ∧ n ∈ ZFSet.omega ∧
      x ∈ X ∧ ∀ r, Q.Le r s → ∃ r', Q.Le r' r ∧ B r' n x := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨h1, h2, h3, h4⟩ ↦ ⟨s, h1, _,
      ZFSet.pair_mem_prod.mpr ⟨h2, h3⟩, rfl, n, h2, x, h3, rfl, fun r _ hr ↦ ?_⟩⟩
    · rintro ⟨_, h1, _, -, he, n', h2, x', h3, he', h4⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      refine ⟨h1, h2, h3, fun r hr ↦ ?_⟩
      obtain ⟨r', -, h⟩ := h4 r hr.mem_left hr
      exact ⟨r', h⟩
    · obtain ⟨r', h⟩ := h4 r hr
      exact ⟨r', h.1.mem_left, h⟩
  have hBE {s n x : ZFSet.{u}} (h : B s n x) : ZFSet.pair s (ZFSet.pair n x) ∈ E := by
    obtain ⟨h1, h2, h3⟩ := hD.sub _ _ _ h.1
    exact hE.mpr ⟨h1, h2, h3, fun r hr ↦ ⟨r, .refl hr.mem_left, hBd h hr⟩⟩
  have hEV : E ∈ V := pairSep_mem (by zfdef [hB, hle]) hP (prod_mem hω hX)
  have hEa {s a : ZFSet.{u}} (h : ZFSet.pair s a ∈ E) : ∃ n ∈ ZFSet.omega, ∃ x ∈ X,
      a = ZFSet.pair n x := by
    obtain ⟨_, -, _, -, he, n, hn, x, hx, h, -⟩ := ZFSet.mem_pairSep.mp h
    exact ⟨n, hn, x, hx, (ZFSet.pair_inj.mp he).2.trans h⟩
  clear_value E
  have hhit : ∀ n ∈ ZFSet.omega.{u}, ∃ t ∈ G, ∃ x ∈ X, B t n x := fun n hn ↦ by
    have hnV := trans hω hn
    obtain ⟨q, hq, ⟨x, hx, h⟩, -⟩ := hG.meets_definable_denseBelow hp₀
      (Q := fun q ↦ ∃ x ∈ X, ZFSet.pair q (ZFSet.pair n x) ∈ D) (by zfdef) fun v _ hv ↦ by
        obtain ⟨t, ht, x, hx⟩ := hD.dense n hn v hv
        exact ⟨t, ht.mem_left, ht, x, (hD.sub _ _ _ hx).2.2, hx⟩
    exact ⟨q, hq, x, hx, h, hfF (hs q hq _ h)⟩
  obtain ⟨p, hp, -, hd⟩ := simultaneous_dense (R := fun n t ↦ ∃ x ∈ X, B t n x) hG hG.one_mem hω
    (by zfdef [hB]) (fun n _ t ⟨x, hx, h⟩ s hs ↦ ⟨x, hx, hBd h hs⟩) hhit
  refine ⟨p, hp, E, ⟨hEV, hX, fun s n x h ↦ ⟨(hE.mp h).1, (hE.mp h).2.1, (hE.mp h).2.2.1⟩,
    fun s t n x h hts ↦ ?_, fun s n x y hx hy ↦ ?_, fun n hn s hs ↦ ?_⟩, fun s hsG a ha ↦ ?_,
    fun s a ha ↦ ?_, fun s hs n hn x hx h ↦ ?_⟩
  · obtain ⟨-, h2, h3, h4⟩ := hE.mp h
    exact hE.mpr ⟨hts.mem_left, h2, h3, fun r hr ↦ h4 r (hr.trans hts)⟩
  · obtain ⟨h1, -, -, h2⟩ := hE.mp hx
    obtain ⟨-, -, -, h3⟩ := hE.mp hy
    obtain ⟨r, hr, h4⟩ := h2 s (.refl h1)
    obtain ⟨r', hr', h5⟩ := h3 r hr
    exact hD.uniq _ _ _ _ (hBd h4 hr').1 h5.1
  · obtain ⟨t, ht, x, -, h⟩ := hd n hn s hs
    exact ⟨t, ht, x, hBE h⟩
  · obtain ⟨n, hn, x, hx, rfl⟩ := hEa ha
    have hnV := trans hω hn
    have hxV := trans hX hx
    obtain ⟨q, hq, h, -⟩ := hG.meets_definable_denseBelow hsG (Q := fun q ↦ B q n x)
      (by zfdef [hB]) fun v _ hv ↦ by
        obtain ⟨t, ht, h⟩ := (hE.mp ha).2.2.2 v hv
        exact ⟨t, ht.mem_left, ht, h⟩
    exact hs q hq _ h.1
  · obtain ⟨n, hn, x, hx, rfl⟩ := hEa ha
    obtain ⟨h1, -, -, h2⟩ := hE.mp ha
    obtain ⟨r, -, h⟩ := h2 s (.refl h1)
    exact h.2
  · refine hE.mpr ⟨hs, hn, hx, fun r hr ↦ ?_⟩
    obtain ⟨r', hr', h'⟩ := h r hr
    obtain ⟨r'', hr'', h''⟩ := (hE.mp h').2.2.2 r' (.refl hr'.mem_left)
    exact ⟨r'', hr''.trans hr', h''⟩

end

namespace Params

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y p q X F E : ZFSet.{u}} {n₀ : ℕ}

/-- If all extensions of a node to some level decide a value in the same way, then so does the
node. -/
private theorem decides_of_level (hv : D.Valid V) (hMV : M ⊆ V) {hT : T ∈ V} {hY : Y ∈ V}
    (hsat : Saturated (D.poset hMV hT hY) X E) (hqV : q ∈ V) (hq : D.IsCond T Y q)
    {t x : ZFSet.{u}} (ht : t ∈ q) {i L : ℕ} (hx : x ∈ X) (hl : lh t ≤ L)
    (hdown : ∀ r r' a, r ∈ V → D.IsCond T Y r → r ⊆ r' → ZFSet.pair r' a ∈ E → ZFSet.pair r a ∈ E)
    (h : ∀ v ∈ q, lh v = L → t ⊆ v → ZFSet.pair (subtreeAt q v) (ZFSet.pair (zfNat i) x) ∈ E) :
    ZFSet.pair (subtreeAt q t) (ZFSet.pair (zfNat i) x) ∈ E := by
  refine hsat _ ((mem_conds_of_valid hMV hv).mpr ⟨subtreeAt_mem hqV (trans hqV ht),
    hq.isCond_cone ht⟩) _
    (zfNat_mem_omega i) x hx fun r hr ↦ ?_
  obtain ⟨hrC, -, hrq⟩ := (poset_le hMV hT hY).mp hr
  obtain ⟨hrV, hrc⟩ := (mem_conds_of_valid hMV hv).mp hrC
  obtain ⟨v, hvr, -, hvl⟩ := hrc.tree.exists_above hrc.ne (n := L) (by rw [lh_empty]; omega)
  have hcV := subtreeAt_mem hrV (trans hrV hvr)
  have hcc := hrc.isCond_cone hvr
  refine ⟨subtreeAt r v, (poset_le hMV hT hY).mpr
    ⟨(mem_conds_of_valid hMV hv).mpr ⟨hcV, hcc⟩, hrC, subtreeAt_subset⟩, ?_⟩
  refine hdown _ _ _ hcV hcc (fun y hy ↦ ?_)
    (h v (subtreeAt_subset (hrq hvr)) hvl (hq.tree.sub_of_cone ht (hrq hvr) (by omega)))
  exact mem_subtreeAt.mpr ⟨subtreeAt_subset (hrq (subtreeAt_subset hy)), (mem_subtreeAt.mp hy).2⟩

/-- A pass of the homogenisation, for the values of a function with a saturated table. -/
private theorem exists_pass_table (hv : D.Valid V) (hMV : M ⊆ V) {hT : T ∈ V} {hY : Y ∈ V}
    {p₀ : ZFSet.{u}} (hE : Table (D.poset hMV hT hY) p₀ X E)
    (hsat : Saturated (D.poset hMV hT hY) X E) (hEF : ∀ s a, ZFSet.pair s a ∈ E → a ∈ F)
    (hFX : F ⊆ ZFSet.prod ZFSet.omega X) {b s : ℕ → ℕ} (hF : ∀ i, (slice F i).encard ≤ b i)
    (hF0 : ∀ i, (slice F i).Nonempty) {σ : ZFSet.{u}} (hσ : Width V s σ) (hs : StrictMono s)
    (hC : ∀ j, s 0 ≤ j → zfNat j ∈ T → ∏ i ∈ Finset.range j, b i ≤ Num.C j)
    (hpV : p ∈ V) (hp : D.IsCond T Y p)
    (hbig : ∀ t ∈ p, s 0 ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) (n₀ + 1) (nums (lab p t))) :
    ∃ q ∈ V, D.IsCond T Y q ∧ q ⊆ p ∧
      (∀ t ∈ q, s 0 ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) n₀ (nums (lab q t))) ∧
      ∀ n, ∀ t ∈ q, s n ≤ lh t → lh t < s (n + 1) → ∀ i < lh t,
        (∀ v ∈ p, lh v = s (n + 1) →
          ∃ x, ZFSet.pair (subtreeAt p v) (ZFSet.pair (zfNat i) x) ∈ E) →
        ∃ x, ZFSet.pair (subtreeAt q t) (ZFSet.pair (zfNat i) x) ∈ E := by
  have hEV := hE.mem
  have hX := hE.set
  have hdown (r r' a : ZFSet.{u}) (hr : r ∈ V) (hrc : D.IsCond T Y r) (hrr : r ⊆ r')
      (h : ZFSet.pair r' a ∈ E) : ZFSet.pair r a ∈ E := by
    obtain ⟨i, -, x, -, rfl⟩ := ZFSet.mem_prod.mp (hFX (hEF _ _ h))
    exact hE.down _ _ _ _ h ((poset_le hMV hT hY).mpr
      ⟨(mem_conds_of_valid hMV hv).mpr ⟨hr, hrc⟩, (hE.sub _ _ _ h).1, hrr⟩)
  let U := ZFSet.pairSep (fun v a ↦ ZFSet.pair (subtreeAt p v) a ∈ E) p (ZFSet.prod ZFSet.omega X)
  have hU {v a : ZFSet.{u}} : ZFSet.pair v a ∈ U ↔ v ∈ p ∧ ZFSet.pair (subtreeAt p v) a ∈ E := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨h1, h2⟩ ↦ ⟨v, h1, a, hFX (hEF _ _ h2), rfl, h2⟩⟩
    rintro ⟨_, h1, _, -, he, h2⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h1, h2⟩
  have hUV : U ∈ V := by
    refine pairSep_mem ?_ hpV (prod_mem omega_mem hX)
    zfdef
    exact .subtreeAt (.const hpV) (.var _)
  obtain ⟨q, hqV, hq, hqp, -, hqb, h⟩ := hp.exists_pass (n₀ := n₀) hv hMV hT hY hpV hX hUV hσ hs
    (fun v i x h ↦ hEF _ _ (hU.mp h).2) hF hF0
    (fun i x hx ↦ (ZFSet.pair_mem_prod.mp (hFX hx)).2) hC hbig
  refine ⟨q, hqV, hq, hqp, hqb, fun n t ht h1 h2 i hi hd ↦ ?_⟩
  obtain ⟨x, hx⟩ := h n t ht h1 h2 i hi fun v hv hvl ↦
    (hd v hv hvl).imp fun x hx ↦ hU.mpr ⟨hv, hx⟩
  obtain ⟨v, hvq, htv, hvl⟩ := hq.tree.exists_above ht h2.le
  have hxX := (ZFSet.pair_mem_prod.mp (hFX (hEF _ _ (hU.mp (hx v hvq hvl htv)).2))).2
  refine ⟨x, decides_of_level hv hMV hsat hqV hq ht hxX h2.le hdown fun v hv hvl htv ↦ ?_⟩
  exact hdown _ _ _ (subtreeAt_mem hqV (trans hqV hv)) (hq.isCond_cone hv)
    (fun y hy ↦ mem_subtreeAt.mpr ⟨hqp (subtreeAt_subset hy), (mem_subtreeAt.mp hy).2⟩)
    (hU.mp (hx v hv hvl htv)).2

/-- There is a sequence of levels such that the nodes of each level decide the values with index
less than the preceding level. -/
theorem exists_breakpoints (hpV : p ∈ V) (hp : D.IsTree p) (hEV : E ∈ V) (hX : X ∈ V)
    (hEX : ∀ s n x, ZFSet.pair s (ZFSet.pair n x) ∈ E → x ∈ X) (k₀ : ℕ)
    (h : ∀ l : ℕ, ∃ L > l, ∀ v ∈ p, lh v = L → ∀ i < l,
      ∃ x, ZFSet.pair (subtreeAt p v) (ZFSet.pair (zfNat i) x) ∈ E) :
    ∃ s : ℕ → ℕ, ∃ σ, Width V s σ ∧ StrictMono s ∧ s 0 = k₀ ∧ ∀ n, ∀ v ∈ p, lh v = s (n + 1) →
      ∀ i < s n, ∃ x, ZFSet.pair (subtreeAt p v) (ZFSet.pair (zfNat i) x) ∈ E := by
  obtain ⟨f, hf, hff, hf0, hfs⟩ := exists_sequence_of_definable (M := V) (A := ZFSet.omega)
    (a := zfNat k₀) (R := fun _ l L ↦ l ∈ L ∧ ∀ v ∈ p, dom v = L → ∀ i ∈ l,
      ∃ x ∈ X, ZFSet.pair (subtreeAt p v) (ZFSet.pair i x) ∈ E) omega_mem (zfNat_mem_omega k₀) (by
        zfdef
        exact .subtreeAt (.const hpV) (.var _)) fun _ _ l hl ↦ by
      obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
      obtain ⟨L, hL, h⟩ := h l
      refine ⟨_, zfNat_mem_omega L, zfNat_mem_iff.mpr hL, fun v hv hvl i hi ↦ ?_⟩
      obtain ⟨i, hi', rfl⟩ := mem_zfNat_nat_iff.mp hi
      obtain ⟨x, hx⟩ := h v hv (lh_eq (hp.seq hv) hvl) i hi'
      exact ⟨x, hEX _ _ _ hx, hx⟩
  choose s hs using fun n : ℕ ↦ mem_omega_iff.mp (apply_mem_codomain hff (zfNat_mem_omega n))
  have hR (n : ℕ) := hfs _ (zfNat_mem_omega n)
  have hR' (n : ℕ) : zfNat (s n) ∈ zfNat (s (n + 1)) ∧ ∀ v ∈ p, dom v = zfNat (s (n + 1)) →
      ∀ i ∈ zfNat (s n), ∃ x ∈ X, ZFSet.pair (subtreeAt p v) (ZFSet.pair i x) ∈ E := by
    rw [← hs n, ← hs (n + 1)]
    exact hR n
  refine ⟨s, f, ⟨hf, hff, fun n ↦ ?_⟩, strictMono_nat_of_lt_succ fun n ↦
    zfNat_mem_iff.mp (hR' n).1, zfNat_injective ((hs 0).symm.trans hf0), fun n v hv hvl i hi ↦ ?_⟩
  · rw [← hs n]
    exact pair_apply_mem (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n)
  · obtain ⟨x, -, hx⟩ := (hR' n).2 v hv (by rw [dom_eq (hp.seq hv), hvl]) _ (zfNat_mem_iff.mpr hi)
    exact ⟨x, hx⟩

/-- Below a condition there is one all of whose late nodes decide the values of a function with
index less than their length. -/
private theorem exists_uniform_cond (hv : D.Valid V) (hMV : M ⊆ V) {hT : T ∈ V} {hY : Y ∈ V}
    (hE : Table (D.poset hMV hT hY) p X E) (hp : p ∈ D.conds V T Y)
    (hsat : Saturated (D.poset hMV hT hY) X E) (hEF : ∀ s a, ZFSet.pair s a ∈ E → a ∈ F)
    (hFX : F ⊆ ZFSet.prod ZFSet.omega X) {b : ℕ → ℕ} (hF : ∀ i, (slice F i).encard ≤ b i)
    (hC : ∀ᶠ j in Filter.atTop, zfNat j ∈ T → ∏ i ∈ Finset.range j, b i ≤ Num.C j) :
    ∃ q ∈ D.conds V T Y, q ⊆ p ∧ ∃ k, ∀ t ∈ q, k ≤ lh t → ∀ i < lh t,
      ∃ x, ZFSet.pair (subtreeAt q t) (ZFSet.pair (zfNat i) x) ∈ E := by
  have hEX (s n x) (h : ZFSet.pair s (ZFSet.pair n x) ∈ E) : x ∈ X := (hE.sub _ _ _ h).2.2
  have hF0 (i : ℕ) : (slice F i).Nonempty := by
    obtain ⟨_, -, x, hx⟩ := hE.dense _ (zfNat_mem_omega i) p (.refl hp)
    exact ⟨x, hEF _ _ hx⟩
  have hdown {r r' a : ZFSet.{u}} (hr : r ∈ D.conds V T Y) (hrr : r ⊆ r')
      (h : ZFSet.pair r' a ∈ E) : ZFSet.pair r a ∈ E := by
    obtain ⟨i, -, x, -, rfl⟩ := ZFSet.mem_prod.mp (hFX (hEF _ _ h))
    exact hE.down _ _ _ _ h ((poset_le hMV hT hY).mpr ⟨hr, (hE.sub _ _ _ h).1, hrr⟩)
  obtain ⟨p₁, hp₁C, hp₁, hlev⟩ := exists_levels hv hMV hT hY hE hp
  obtain ⟨hp₁V, hp₁c⟩ := (mem_conds_of_valid hMV hv).mp hp₁C
  have hcone {q v : ZFSet.{u}} (hq : q ∈ D.conds V T Y) (hv' : v ∈ q) :
      subtreeAt q v ∈ D.conds V T Y := by
    obtain ⟨hqV, hqc⟩ := (mem_conds_of_valid hMV hv).mp hq
    exact (mem_conds_of_valid hMV hv).mpr ⟨subtreeAt_mem hqV (trans hqV hv'), hqc.isCond_cone hv'⟩
  -- The levels.
  obtain ⟨k₁, hk₁⟩ := hp₁c.big 2
  obtain ⟨k₂, hk₂⟩ := Filter.eventually_atTop.mp hC
  obtain ⟨s, σ, hσ, hs, hs0, hsd⟩ := exists_breakpoints hp₁V hp₁c.tree hE.mem hE.set hEX
    (max k₁ k₂) fun l ↦ by
      choose L hL using hlev
      refine ⟨max (l + 1) ((Finset.range l).sup L), by omega, fun v hv' hvl i hi ↦ ?_⟩
      have hiL : L i ≤ (Finset.range l).sup L := Finset.le_sup (Finset.mem_range.mpr hi)
      obtain ⟨w, hw, hwv, hwl⟩ := exists_cut (n := L i) (hp₁c.tree.seq hv') (by omega)
      obtain ⟨x, -, hx⟩ := hL i w (hp₁c.down v hv' w hw hwv) hwl
      refine ⟨x, hdown (hcone hp₁C hv') (fun y hy ↦ mem_subtreeAt.mpr ⟨subtreeAt_subset hy, ?_⟩) hx⟩
      rcases (mem_subtreeAt.mp hy).2 with h | h
      · exact finSeqs_prefix_linear (hp₁c.tree.seq (subtreeAt_subset hy)) hw (hp₁c.tree.seq hv') h
          hwv
      · exact .inr fun _ hz ↦ h (hwv hz)
  have hC' (j : ℕ) (hj : s 0 ≤ j) := hk₂ j (by omega)
  obtain ⟨q₁, hq₁V, hq₁, hq₁p, hq₁b, h₁⟩ := exists_pass_table (n₀ := 1) hv hMV hE hsat hEF hFX hF
    hF0 hσ hs hC' hp₁V hp₁c fun t ht hl ↦ hk₁ t ht (by omega)
  obtain ⟨q₂, hq₂V, hq₂, hq₂p, -, h₂⟩ := exists_pass_table (n₀ := 0) hv hMV hE hsat hEF hFX hF
    hF0 hσ hs hC' hq₁V hq₁ hq₁b
  refine ⟨q₂, (mem_conds_of_valid hMV hv).mpr ⟨hq₂V, hq₂⟩, fun _ h ↦ hp₁ (hq₁p (hq₂p h)), s 0,
    fun t ht hl i hi ↦ ?_⟩
  obtain ⟨n, h3, h4⟩ := exists_block hs hl
  refine h₂ n t ht h3 h4 i hi fun v hv' hvl ↦ ?_
  have hlt := hs (Nat.lt_succ_self (n + 1))
  exact h₁ (n + 1) v hv' hvl.ge (hvl ▸ hlt) i (by omega) fun w hw hwl ↦ hsd (n + 1) w hw hwl i
    (by omega)

/-- Below a condition there is one for which the values of a function are captured by a small
slalom. -/
private theorem exists_slim (hv : D.Valid V) (hMV : M ⊆ V) {hT : T ∈ V} {hY : Y ∈ V}
    (hE : Table (D.poset hMV hT hY) p X E) (hp : p ∈ D.conds V T Y)
    (hsat : Saturated (D.poset hMV hT hY) X E) (hEF : ∀ s a, ZFSet.pair s a ∈ E → a ∈ F)
    (hFX : F ⊆ ZFSet.prod ZFSet.omega X) {b c : ℕ → ℕ} (hF : ∀ i, (slice F i).encard ≤ b i)
    (hC : ∀ᶠ j in Filter.atTop, zfNat j ∈ T → ∏ i ∈ Finset.range j, b i ≤ Num.C j)
    (hc : ∀ᶠ j in Filter.atTop, D.W j ≤ c j) (hc1 : ∀ n, 1 ≤ c n) :
    ∃ q, (D.poset hMV hT hY).Le q p ∧ ∃ S, Slim V X c S ∧
      ∀ n ∈ ZFSet.omega, Hit (D.poset hMV hT hY) E q S n := by
  have hEV := hE.mem
  have hX := hE.set
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨q, hqC, hqp, k, hk⟩ := exists_uniform_cond hv hMV hE hp hsat hEF hFX hF hC
  obtain ⟨hqV, hq⟩ := (mem_conds_of_valid hMV hv).mp hqC
  have hcone {q v : ZFSet.{u}} (hq : q ∈ D.conds V T Y) (hv' : v ∈ q) :
      subtreeAt q v ∈ D.conds V T Y := by
    obtain ⟨hqV, hqc⟩ := (mem_conds_of_valid hMV hv).mp hq
    exact (mem_conds_of_valid hMV hv).mpr ⟨subtreeAt_mem hqV (trans hqV hv'), hqc.isCond_cone hv'⟩
  obtain ⟨m₀, hm₀⟩ := Filter.eventually_atTop.mp hc
  let m := max k m₀
  obtain ⟨t₀, ht₀, -, htl⟩ := hq.tree.exists_above hq.ne (n := m) (by rw [lh_empty]; omega)
  have ht₀V := trans hqV ht₀
  have hmV := zfNat_mem (M := V) m
  let S := ZFSet.pairSep (fun i x ↦ ∃ t ∈ q, t₀ ⊆ t ∧
    ((i ∈ zfNat m ∧ dom t = zfNat m) ∨ (zfNat m ⊆ i ∧ dom t = insert i i)) ∧
      ZFSet.pair (subtreeAt q t) (ZFSet.pair i x) ∈ E) ZFSet.omega X
  have hSV : S ∈ V := by
    refine pairSep_mem ?_ hω hX
    zfdef
    exact .subtreeAt (.const hqV) (.var _)
  have hS {i : ℕ} {x : ZFSet.{u}} : ZFSet.pair (zfNat i) x ∈ S ↔ ∃ t ∈ q, t₀ ⊆ t ∧
      lh t = max m (i + 1) ∧ ZFSet.pair (subtreeAt q t) (ZFSet.pair (zfNat i) x) ∈ E := by
    have hd {t : ZFSet.{u}} (ht : t ∈ q) : ((zfNat i ∈ zfNat.{u} m ∧ dom t = zfNat m) ∨
        (zfNat.{u} m ⊆ zfNat i ∧ dom t = insert (zfNat i) (zfNat i))) ↔ lh t = max m (i + 1) := by
      rw [dom_eq (hq.tree.seq ht), show insert (zfNat.{u} i) (zfNat i) = zfNat (i + 1) from rfl,
        zfNat_injective.eq_iff, zfNat_injective.eq_iff, zfNat_mem_iff, zfNat_subset_iff]
      omega
    refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨t, h1, h2, h3, h4⟩ ↦ ⟨_, zfNat_mem_omega i, x,
      (hE.sub _ _ _ h4).2.2, rfl, t, h1, h2, (hd h1).mpr h3, h4⟩⟩
    rintro ⟨_, -, _, -, he, t, h1, h2, h3, h4⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨t, h1, h2, (hd h1).mp h3, h4⟩
  refine ⟨subtreeAt q t₀, (poset_le hMV hT hY).mpr ⟨hcone hqC ht₀, hp, fun _ h ↦
    hqp (subtreeAt_subset h)⟩, S,
    ⟨hSV, fun z hz ↦ ?_, fun i ↦ ?_⟩, fun n hn s hs ↦ ?_⟩
  · obtain ⟨i, hi, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩
  · choose! g hg using fun x (hx : x ∈ slice S i) ↦ hS.mp hx
    have hinj : Set.InjOn g (slice S i) := fun x hx y hy he ↦
      hE.uniq _ _ _ _ (hg x hx).2.2.2 (he ▸ (hg y hy).2.2.2)
    by_cases hi : i < m
    · refine le_trans (Set.encard_le_one_iff.mpr fun x y hx hy ↦ hinj hx hy ?_)
        (by exact_mod_cast hc1 i)
      have h (x) (hx : x ∈ slice S i) : t₀ = g x := eq_of_lh (hq.tree.seq ht₀)
        (hq.tree.seq (hg x hx).1) (hg x hx).2.1 (by rw [(hg x hx).2.2.1]; omega)
      exact (h x hx).symm.trans (h y hy)
    · refine (Set.encard_le_encard_of_injOn (t := {t | t ∈ D.full ∧ lh t = i + 1})
        (fun x hx ↦ ?_) hinj).trans ((D.encard_level_le (i + 1)).trans ?_)
      · exact ⟨hq.tree.sub (hg x hx).1, by rw [(hg x hx).2.2.1]; omega⟩
      · exact_mod_cast (D.prod_le_W i).trans (hm₀ i (by omega))
  · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨hsC, -, hsq⟩ := (poset_le hMV hT hY).mp hs
    have hsc := ((mem_conds_of_valid hMV hv).mp hsC).2
    obtain ⟨v, hvs, -, hvl⟩ := hsc.tree.exists_above hsc.ne (n := max m (i + 1))
      (by rw [lh_empty]; omega)
    have hvq := subtreeAt_subset (hsq hvs)
    obtain ⟨x, hx⟩ := hk v hvq (by omega) i (by omega)
    refine ⟨subtreeAt s v, (poset_le hMV hT hY).mpr ⟨hcone hsC hvs, hsC, subtreeAt_subset⟩, x,
      hE.down _ _ _ _ hx ((poset_le hMV hT hY).mpr ⟨hcone hsC hvs, hcone hqC hvq, fun y hy ↦ ?_⟩),
      hS.mpr ⟨v, hvq, hq.tree.sub_of_cone ht₀ (hsq hvs) (by omega), hvl, hx⟩⟩
    exact mem_subtreeAt.mpr ⟨subtreeAt_subset (hsq (subtreeAt_subset hy)), (mem_subtreeAt.mp hy).2⟩

end

variable {M N : CTM.{u}} {D : Params M.carrier} {T Y : ZFSet.{u}}

/-- **Localization.** Functions in an extension by the poset with values in the sections of a
relation of the ground model are captured by slaloms of the ground model of all wide widths, if
the products of the numbers of elements of the sections are small at almost all levels in `T`. -/
theorem poset_localizes (hMN : M.carrier ⊆ N.carrier) (hT : T ∈ N.carrier) (hY : Y ∈ N.carrier)
    (𝓑 : (ℕ → ℕ) → Prop) (h𝓑 : ∀ b, 𝓑 b → ∀ᶠ i in Filter.atTop, zfNat i ∈ T →
      ∏ t ∈ Finset.range i, b t ≤ Num.C i) (H : Set ZFSet.{u})
    (hH : IsGeneric (D.poset hMN hT hY) H) :
    LocalizesIn (widths M.carrier) 𝓑 N.carrier (N.extend _ hH).carrier := by
  intro c γ hγ hcg hc1 hcw X hXM F hF hFX ⟨b, hb, hFb⟩ f hf hfun hfF
  have hX := hMN hXM
  have hγN : Width N.carrier c γ := ⟨hMN hγ.mem, hγ.func, hγ.val⟩
  obtain ⟨p, hp, E, hE, hs, hEF, hsat⟩ := exists_saturated_table hH hX hF hf hfun hfF
  have hh := hE.definable_hit
  have hsl := definable_slim hγN hX
  have hcW : ∀ᶠ j in Filter.atTop, D.W j ≤ c j := (D.W_le hcw).mono fun j hj ↦
    (Nat.le_mul_of_pos_left _ (Nat.succ_pos j)).trans hj
  obtain ⟨q, hq, ⟨S, -, hS, hhit⟩, -⟩ := hH.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ S ∈ N.carrier, Slim N.carrier X c S ∧
      ∀ n ∈ ZFSet.omega, Hit (D.poset hMN hT hY) E q S n)
    (by zfdef [hh, hsl]) (fun v hv hvp ↦ by
      by_cases hval : D.Valid N.carrier
      · obtain ⟨q, hq, S, hS, h⟩ := exists_slim hval hMN (hE.below hvp) hv hsat hEF hFX hFb
          (h𝓑 b hb) hcW hc1
        exact ⟨q, hq.mem_left, hq, S, hS.mem, hS, h⟩
      have huniq {s} (hs : (D.poset hMN hT hY).Le s v) : s = v :=
        (eq_full_of_not_valid hMN hval hs.mem_left).trans (eq_full_of_not_valid hMN hval hv).symm
      have hEV := hE.mem
      have hvV := trans (D.poset hMN hT hY).P_mem hv
      let S := ZFSet.pairSep (fun i x ↦ ZFSet.pair v (ZFSet.pair i x) ∈ E) ZFSet.omega X
      have hS : S ∈ N.carrier := pairSep_mem (by zfdef) omega_mem hX
      refine ⟨v, hv, .refl hv, S, hS, ⟨hS, fun z hz ↦ ?_, fun n ↦ ?_⟩, fun n hn s hsv ↦ ?_⟩
      · obtain ⟨i, hi, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩
      · refine le_trans (Set.encard_le_one_iff.mpr fun x y hx hy ↦ ?_) (by exact_mod_cast hc1 n)
        obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp hx
        obtain ⟨_, -, _, -, he', h'⟩ := ZFSet.mem_pairSep.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp he'
        exact hE.uniq _ _ _ _ h (h1 ▸ h')
      · obtain ⟨t, hts, x, hx⟩ := hE.dense n hn s (hsv.trans hvp)
        exact ⟨t, hts, x, hx, ZFSet.mem_pairSep.mpr ⟨n, hn, x, (hE.sub _ _ _ hx).2.2, rfl,
          huniq (hts.trans hsv) ▸ hx⟩⟩)
  refine ⟨S, hS, fun z hz ↦ ?_⟩
  obtain ⟨n, hn, x, -, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
  exact hE.captured hS.mem hH hfun hs hq (hhit n hn) hz

end Params

end TopologyByExample.Forcing.CreatureQSet
