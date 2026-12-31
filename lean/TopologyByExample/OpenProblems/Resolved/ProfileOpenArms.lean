/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileVariation
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic

/-!
# Separating discrete sets in completely normal continua

Give each point a continuous function supported in its assigned open set.
At a positive level, consider the component containing that point. On the
closed sets detecting variation of the functions, these components have
countably many possible interactions. Within each of countably many colours,
one can separate their upper and lower parts simultaneously. The separation
persists on nearby components. Applying the variation theorem once more
gives neighbourhoods with countable intersection degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.ProfileOpenArms

open ProfileVariation

variable {I X : Type} [TopologicalSpace X]

private theorem colors (N : I → Set I) (hN : ∀ i, (N i).Countable) :
    ∃ c : I → ℕ, ∀ i j, j ∈ N i → i ∈ N j → c i = c j → i = j := by
  classical
  let step (s : Set I) := ⋃ i ∈ s, N i
  let R (i : I) := ⋃ n : ℕ, step^[n] {i}
  have count (i : I) : (R i).Countable := by
    apply countable_iUnion
    intro n
    induction n with
    | zero => exact countable_singleton i
    | succ n ih =>
      rw [iterate_succ_apply']
      exact ih.biUnion fun j _ ↦ hN j
  have sub (i j : I) (h : j ∈ N i) : R j ⊆ R i := by
    have hm : Monotone step := fun _ _ h ↦ biUnion_subset_biUnion_left h
    have hs : {j} ⊆ step {i} := singleton_subset_iff.mpr
      (mem_iUnion₂.mpr ⟨i, mem_singleton _, h⟩)
    apply iUnion_subset
    intro n
    exact ((hm.iterate n) hs).trans (subset_iUnion (fun k ↦ step^[k] {i}) (n + 1))
  have self (i : I) : i ∈ R i := mem_iUnion.mpr ⟨0, mem_singleton _⟩
  choose code hc using fun s : Set I ↦ show ∃ f : I → ℕ, s.Countable → InjOn f s by
    by_cases h : s.Countable
    · obtain ⟨f, hf⟩ := countable_iff_exists_injOn.mp h
      exact ⟨f, fun _ ↦ hf⟩
    exact ⟨fun _ ↦ 0, fun h' ↦ (h h').elim⟩
  refine ⟨fun i ↦ code (R i) i, fun i j hij hji he ↦ ?_⟩
  have h : R j = R i := (sub i j hij).antisymm (sub j i hji)
  change code (R i) i = code (R j) j at he
  rw [h] at he
  exact hc _ (count i) (self i) (h ▸ self j) he

private theorem relative_shrink [CompletelyNormalSpace X] {S A U : Set X}
    (ho : IsOpen U) (ha : A ⊆ U) (hr : S ∩ closure A ⊆ A) :
    ∃ V : Set X, IsOpen V ∧ A ⊆ V ∧ S ∩ closure V ⊆ U := by
  have h₁ : Disjoint (closure A) (S \ U) :=
    disjoint_left.mpr fun _ hx hy ↦ hy.2 (ha (hr ⟨hy.1, hx⟩))
  have h₂ : Disjoint A (closure (S \ U)) :=
    disjoint_left.mpr fun _ hx hy ↦
      closure_minimal (sdiff_subset_compl S U) ho.isClosed_compl hy (ha hx)
  obtain ⟨V, W, hv, hw, hav, hsw, hd⟩ :=
    separatedNhds_iff_disjoint.mpr (completely_normal h₁ h₂)
  exact ⟨V, hv, hav, fun _ hx ↦ by_contra fun hn ↦
    (hd.closure_left hw).notMem_of_mem_left hx.2 (hsw ⟨hx.1, hn⟩)⟩

private theorem relative_separate [CompletelyNormalSpace X] {S A B : Set X} (ha : A ⊆ S)
    (hb : B ⊆ S) (hca : S ∩ closure A ⊆ A) (hcb : S ∩ closure B ⊆ B) (hd : Disjoint A B) :
    ∃ H L : Set X, IsOpen H ∧ IsOpen L ∧ A ⊆ H ∧ B ⊆ L ∧
      Disjoint (S ∩ closure H) (closure L) := by
  have h₁ : Disjoint (closure A) B :=
    disjoint_left.mpr fun _ hx hy ↦ hd.notMem_of_mem_left (hca ⟨hb hy, hx⟩) hy
  have h₂ : Disjoint A (closure B) :=
    disjoint_left.mpr fun _ hx hy ↦ hd.notMem_of_mem_left hx (hcb ⟨ha hx, hy⟩)
  obtain ⟨V, W, hv, hw, hav, hbw, hd'⟩ :=
    separatedNhds_iff_disjoint.mpr (completely_normal h₁ h₂)
  obtain ⟨H, hh, ha', hv'⟩ := relative_shrink hv hav hca
  obtain ⟨L, hl, hb', hw'⟩ := relative_shrink hw hbw hcb
  exact ⟨H, L, hh, hl, ha', hb', disjoint_left.mpr fun _ hx hy ↦
    hd'.notMem_of_mem_left (hv' hx) (hw' ⟨hx.1, hy⟩)⟩

private theorem nearby [T2Space X] {K W : Set X} (hk : IsCompact K)
    {x : X} (hx : x ∈ K) (hw : IsOpen W) (hs : connectedComponentIn K x ⊆ W) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V, y ∈ K → connectedComponentIn K y ⊆ W := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let B : Set K := Subtype.val ⁻¹' Wᶜ
  have hb : IsClosed B := hw.isClosed_compl.preimage continuous_subtypeVal
  let N := {s : Set K // IsClopen s ∧ (⟨x, hx⟩ : K) ∈ s}
  have hd : Disjoint B (⋂ s : N, s.val) := by
    rw [← connectedComponent_eq_iInter_isClopen, disjoint_left]
    intro y hy hy'
    exact hy (hs (by rw [connectedComponentIn_eq_image hx]; exact mem_image_of_mem _ hy'))
  obtain ⟨F, hf⟩ := hb.isCompact.elim_finite_subfamily_closed (fun s : N ↦ s.val)
    (fun s ↦ s.property.1.isClosed) hd
  let A : Set K := ⋂ s ∈ F, s.val
  have ha : IsClopen A := isClopen_biInter_finset fun s _ ↦ s.property.1
  obtain ⟨V, hv, hve⟩ := isOpen_induced_iff.mp ha.isOpen
  have hxa : (⟨x, hx⟩ : K) ∈ A := mem_iInter₂.mpr fun s _ ↦ s.property.2
  refine ⟨V, hv, show (⟨x, hx⟩ : K) ∈ Subtype.val ⁻¹' V from hve.symm ▸ hxa, ?_⟩
  intro y hy hyk
  have hya : (⟨y, hyk⟩ : K) ∈ A := by rw [← hve]; exact hy
  rw [connectedComponentIn_eq_image hyk]
  rintro _ ⟨z, hz, rfl⟩
  exact by_contra fun hn ↦ hf.notMem_of_mem_left (show z ∈ B from hn)
    (ha.connectedComponent_subset hya hz)


/-- The points can be assigned neighbourhoods disjoint within each of countably many colours. -/
@[expose] public def Colored (p : I → X) : Prop :=
  ∃ (c : I → ℕ) (V : I → Set X), (∀ i, IsOpen (V i)) ∧ (∀ i, p i ∈ V i) ∧
    ∀ i j, c i = c j → i ≠ j → Disjoint (V i) (V j)

/-- Refinement of a countable colouring. -/
public theorem combine {p : I → X} (c : I → ℕ)
    (h : ∀ n, Colored (fun i : {i | c i = n} ↦ p i.val)) : Colored p := by
  choose d V ho hp hd using h
  let a (i : I) : {j | c j = c i} := ⟨i, rfl⟩
  refine ⟨fun i ↦ Nat.pair (c i) (d (c i) (a i)), fun i ↦ V (c i) (a i),
    fun i ↦ ho _ _, fun i ↦ hp _ _, fun i j he hne ↦ ?_⟩
  obtain ⟨e, h'⟩ := Nat.pair_eq_pair.mp he
  have aux (m n : ℕ) (i : {j | c j = m}) (j : {k | c k = n}) (h : m = n)
      (h' : d m i = d n j) (hne : i.val ≠ j.val) : Disjoint (V m i) (V n j) := by
    subst n
    exact hd _ i j h' fun e ↦ hne (congrArg Subtype.val e)
  exact aux _ _ (a i) (a j) e h' hne

private structure Family (p : I → X) where
  f : I → X → ℝ
  cont : ∀ i, Continuous (f i)
  at_point : ∀ i, f i (p i) = 5
  off_point : ∀ i j, i ≠ j → f i (p j) = 0
  zero : ∀ i, ∃ x, f i x = 0
  fin : ∀ x, {i | 0 < f i x}.Finite
  N : I → Set I
  count : ∀ i, (N i).Countable
  Z : I → Set X
  closed : ∀ i, IsClosed (Z i)
  sees : ∀ i j x, x ∈ Z i → 0 < f j x → j ∈ N i
  hits : ∀ i C, IsCompact C → IsPreconnected C →
    (∃ x ∈ C, ∃ y ∈ C, f i x ≠ f i y) → (C ∩ Z i).Nonempty

namespace Family

variable {p : I → X} (F : Family p)

private def restrict {J : Type} {e : J → I} (he : Injective e) :
    Family (fun i ↦ p (e i)) where
  f i := F.f (e i)
  cont i := F.cont (e i)
  at_point i := F.at_point (e i)
  off_point i j h := F.off_point (e i) (e j) (he.ne h)
  zero i := F.zero (e i)
  fin x := (F.fin x).preimage he.injOn
  N i := e ⁻¹' F.N (e i)
  count i := (F.count (e i)).preimage he
  Z i := F.Z (e i)
  closed i := F.closed (e i)
  sees i j := F.sees (e i) (e j)
  hits i := F.hits (e i)

private def U (i : I) := {x | 0 < F.f i x}
private def K (i : I) := {x | 1 ≤ F.f i x}
private noncomputable def C (i : I) := connectedComponentIn (F.K i) (p i)
private noncomputable def mark (i : I) := F.C i ∩ F.Z i

private theorem u_open (i : I) : IsOpen (F.U i) :=
  isOpen_lt continuous_const (F.cont i)

private theorem k_closed (i : I) : IsClosed (F.K i) :=
  isClosed_le continuous_const (F.cont i)

private theorem k_sub (i : I) : F.K i ⊆ F.U i :=
  fun x h ↦ (show (0 : ℝ) < 1 from zero_lt_one).trans_le (show 1 ≤ F.f i x from h)

private theorem k_center (i : I) : p i ∈ F.K i := by
  change 1 ≤ F.f i (p i)
  rw [F.at_point]
  norm_num

private theorem mark_sub (i : I) : F.mark i ⊆ F.U i :=
  inter_subset_left.trans ((connectedComponentIn_subset _ _).trans (F.k_sub i))

private theorem necessary [CompactSpace X] (i j : I) (hne : i ≠ j)
    {x : X} (hx : x ∈ F.mark i) (hu : x ∈ F.U j) : j ∈ F.N i ∧ i ∈ F.N j := by
  have hv : F.f j x ≠ F.f j (p i) := by
    rw [F.off_point j i hne.symm]
    exact ne_of_gt hu
  obtain ⟨z, hz, h⟩ := F.hits j (F.C i)
    (isClosed_connectedComponentIn_of_isClosed (F.k_closed i) _).isCompact
    isPreconnected_connectedComponentIn ⟨x, hx.1, p i, mem_connectedComponentIn (F.k_center i), hv⟩
  exact ⟨F.sees _ _ _ hx.2 hu,
    F.sees _ _ _ h (F.k_sub i (connectedComponentIn_subset _ _ hz))⟩

private def Clean : Prop := ∀ i j, j ∈ F.N i → i ∈ F.N j → i = j

private theorem local_union (h : F.Clean) [CompactSpace X] (A : I → Set X)
    (ha : ∀ i, A i ⊆ F.mark i) (hc : ∀ i, IsClosed (A i)) (j : I) :
    F.U j ∩ closure (⋃ i, A i) ⊆ A j := by
  have hs : (⋃ i, A i) ⊆ A j ∪ (F.U j)ᶜ := by
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    by_cases he : i = j
    · exact .inl (he ▸ hi)
    exact .inr fun hu ↦ he ((F.necessary i j he (ha i hi) hu).elim (h _ _))
  exact fun _ hx ↦ (closure_minimal hs ((hc j).union (F.u_open j).isClosed_compl)
    hx.2).resolve_right (not_not.mpr hx.1)


private def upper (i : I) := F.Z i ∩ {x | 3 ≤ F.f i x}
private def lower (i : I) := F.Z i ∩ {x | F.f i x ≤ 2}

private theorem upper_closed (i : I) : IsClosed (F.upper i) :=
  (F.closed _).inter (isClosed_le continuous_const (F.cont i))

private theorem lower_closed (i : I) : IsClosed (F.lower i) :=
  (F.closed _).inter (isClosed_le (F.cont i) continuous_const)

private theorem separation [CompactSpace X] [CompletelyNormalSpace X] (h : F.Clean) :
    ∃ H L : Set X, IsOpen H ∧ IsOpen L ∧ (∀ i, F.C i ∩ F.upper i ⊆ H) ∧
      (∀ i, F.C i ∩ F.lower i ⊆ L) ∧ Disjoint ((⋃ i, F.U i) ∩ closure H) (closure L) := by
  let A (i : I) := F.C i ∩ F.upper i
  let B (i : I) := F.C i ∩ F.lower i
  have ha (i : I) : A i ⊆ F.mark i := fun _ hx ↦ ⟨hx.1, hx.2.1⟩
  have hb (i : I) : B i ⊆ F.mark i := fun _ hx ↦ ⟨hx.1, hx.2.1⟩
  have hc (i : I) : IsClosed (F.C i) :=
    isClosed_connectedComponentIn_of_isClosed (F.k_closed i) _
  have hm (i : I) : F.mark i ⊆ ⋃ i, F.U i := (F.mark_sub i).trans (subset_iUnion F.U i)
  have hca := F.local_union h A ha fun i ↦ (hc i).inter (F.upper_closed i)
  have hcb := F.local_union h B hb fun i ↦ (hc i).inter (F.lower_closed i)
  have hadd {D : I → Set X} (hD : ∀ i, F.U i ∩ closure (⋃ i, D i) ⊆ D i) :
      (⋃ i, F.U i) ∩ closure (⋃ i, D i) ⊆ ⋃ i, D i := by
    rintro x ⟨hx, hd⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨i, hD i ⟨hi, hd⟩⟩
  have hd : Disjoint (⋃ i, A i) (⋃ i, B i) := by
    rw [disjoint_left]
    intro x hx hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    have hj := hcb i ⟨F.mark_sub i (ha i hi), subset_closure hy⟩
    have h1 : 3 ≤ F.f i x := hi.2.2
    have h2 : F.f i x ≤ 2 := hj.2.2
    linarith
  obtain ⟨H, L, hh, hl, hs, ht, hd'⟩ := relative_separate
    (iUnion_subset fun i ↦ (ha i).trans (hm i)) (iUnion_subset fun i ↦ (hb i).trans (hm i))
    (hadd hca) (hadd hcb) hd
  exact ⟨H, L, hh, hl, fun i ↦ (subset_iUnion A i).trans hs,
    fun i ↦ (subset_iUnion B i).trans ht, hd'⟩

private theorem crosses [T2Space X] [CompactSpace X] [PreconnectedSpace X]
    (i : I) {x : X} (hx : 4 < F.f i x) :
    (connectedComponentIn (F.K i) x ∩ F.upper i).Nonempty ∧
      (connectedComponentIn (F.K i) x ∩ F.lower i).Nonempty := by
  let B := connectedComponentIn (F.K i) x
  have hk : IsCompact B :=
    (isClosed_connectedComponentIn_of_isClosed (F.k_closed i) _).isCompact
  have hc : IsPreconnected B := isPreconnected_connectedComponentIn
  have hxK : x ∈ F.K i := show 1 ≤ F.f i x by linarith
  have hxb : x ∈ B := mem_connectedComponentIn hxK
  have hlow : ∃ y ∈ B, F.f i y ≤ 1 := by
    have he : ¬ univ ⊆ F.K i := by
      obtain ⟨z, hz⟩ := F.zero i
      intro h
      have h1 : 1 ≤ F.f i z := h (mem_univ z)
      linarith
    obtain ⟨y, hy, hny⟩ := bump isCompact_univ isPreconnected_univ
      (F.k_closed i) he ⟨mem_univ x, hxK⟩
    rw [univ_inter] at hy
    refine ⟨y, hy, closure_minimal (s := (F.K i)ᶜ) (t := {z | F.f i z ≤ 1})
      ?_ (isClosed_le (F.cont i) continuous_const) hny⟩
    exact fun z hz ↦ le_of_not_ge (show ¬ 1 ≤ F.f i z from hz)
  obtain ⟨y, hy, hfy⟩ := hlow
  constructor
  · let S := {z | 3 ≤ F.f i z}
    have hs : IsClosed S := isClosed_le continuous_const (F.cont i)
    have hsx : x ∈ B ∩ S := ⟨hxb, show 3 ≤ F.f i x by linarith⟩
    have hn : ¬ B ⊆ S := fun h ↦
      (show F.f i y < 3 by linarith).not_ge (h hy)
    obtain ⟨z, hz, hz'⟩ := bump hk hc hs hn hsx
    have hz3 : F.f i z ≤ 3 :=
      closure_minimal (s := Sᶜ) (t := {u | F.f i u ≤ 3})
        (fun u hu ↦ le_of_not_ge (show ¬ 3 ≤ F.f i u from hu))
        (isClosed_le (F.cont i) continuous_const) hz'
    obtain ⟨w, hw, hwz⟩ := F.hits i (connectedComponentIn (B ∩ S) x)
      (isClosed_connectedComponentIn_of_isClosed (hk.isClosed.inter hs) _).isCompact
      isPreconnected_connectedComponentIn ⟨x, mem_connectedComponentIn hsx, z, hz, by linarith⟩
    obtain ⟨h1, h2⟩ := connectedComponentIn_subset _ _ hw
    exact ⟨w, h1, hwz, h2⟩
  let S := {z | F.f i z ≤ 2}
  have hs : IsClosed S := isClosed_le (F.cont i) continuous_const
  have hsy : y ∈ B ∩ S := ⟨hy, show F.f i y ≤ 2 by linarith⟩
  have hn : ¬ B ⊆ S := fun h ↦ (show 2 < F.f i x by linarith).not_ge (h hxb)
  obtain ⟨z, hz, hz'⟩ := bump hk hc hs hn hsy
  have hz2 : 2 ≤ F.f i z :=
    closure_minimal (s := Sᶜ) (t := {u | 2 ≤ F.f i u})
      (fun u hu ↦ le_of_not_ge (show ¬ F.f i u ≤ 2 from hu))
      (isClosed_le continuous_const (F.cont i)) hz'
  obtain ⟨w, hw, hwz⟩ := F.hits i (connectedComponentIn (B ∩ S) y)
    (isClosed_connectedComponentIn_of_isClosed (hk.isClosed.inter hs) _).isCompact
    isPreconnected_connectedComponentIn ⟨y, mem_connectedComponentIn hsy, z, hz, by linarith⟩
  obtain ⟨h1, h2⟩ := connectedComponentIn_subset _ _ hw
  exact ⟨w, h1, hwz, h2⟩


variable [T2Space X] [CompactSpace X] [PreconnectedSpace X]

private theorem shrink (i : I) {H L : Set X} (hh : IsOpen H) (hl : IsOpen L)
    (hH : F.C i ∩ F.upper i ⊆ H) (hL : F.C i ∩ F.lower i ⊆ L) :
    ∃ V : Set X, IsOpen V ∧ p i ∈ V ∧ V ⊆ F.K i ∧
      ∀ y ∈ V, (connectedComponentIn (F.K i) y ∩ H).Nonempty ∧
        (connectedComponentIn (F.K i) y ∩ L).Nonempty := by
  let W := (F.upper i \ H)ᶜ ∩ (F.lower i \ L)ᶜ
  have hw : IsOpen W := ((F.upper_closed i).sdiff hh).isOpen_compl.inter
    ((F.lower_closed i).sdiff hl).isOpen_compl
  have hs : F.C i ⊆ W := fun _ hx ↦
    ⟨fun h ↦ h.2 (hH ⟨hx, h.1⟩), fun h ↦ h.2 (hL ⟨hx, h.1⟩)⟩
  obtain ⟨V, hv, hx, hy⟩ := nearby (F.k_closed i).isCompact (F.k_center i) hw hs
  have sub : V ∩ {y | 4 < F.f i y} ⊆ F.K i := by
    rintro y ⟨-, h⟩
    exact (show (1 : ℝ) ≤ 4 by norm_num).trans (le_of_lt (show 4 < F.f i y from h))
  refine ⟨_, hv.inter (isOpen_lt continuous_const (F.cont i)),
    ⟨hx, show 4 < F.f i (p i) by rw [F.at_point]; norm_num⟩, sub, ?_⟩
  intro y h
  obtain ⟨⟨u, hu, hu'⟩, ⟨v, hv, hv'⟩⟩ := F.crosses i h.2
  have hh' := hy y h.1 (sub h)
  exact ⟨⟨u, hu, by_contra fun hn ↦ (hh' hu).1 ⟨hu', hn⟩⟩,
    v, hv, by_contra fun hn ↦ (hh' hv).2 ⟨hv', hn⟩⟩

variable [CompletelyNormalSpace X]

private theorem clean_colored (h : F.Clean) : Colored p := by
  obtain ⟨H, L, hh, hl, hH, hL, hd⟩ := F.separation h
  choose V hv hx hs hcross using fun i ↦ F.shrink i hh hl (hH i) (hL i)
  let A (i : I) := {j | (V i ∩ V j).Nonempty}
  have count (i : I) : (A i).Countable := by
    have hd' : Disjoint (F.K i ∩ closure H) (F.K i ∩ closure L) :=
      hd.mono (inter_subset_inter_left _ ((F.k_sub i).trans (subset_iUnion F.U i)))
        inter_subset_right
    obtain ⟨g, hg, hgl, -⟩ := exists_continuous_zero_one_of_isClosed
      ((F.k_closed i).inter isClosed_closure) ((F.k_closed i).inter isClosed_closure) hd'
    obtain ⟨N, hN, hgN⟩ := detect F.u_open F.fin g.continuous
    refine ((F.count i).union hN).mono ?_
    rintro j ⟨y, hi, hj⟩
    by_cases hn : j ∈ F.N i
    · exact .inl hn
    let B := connectedComponentIn (F.K j) y
    have hk : IsCompact B :=
      (isClosed_connectedComponentIn_of_isClosed (F.k_closed j) _).isCompact
    have hc : IsPreconnected B := isPreconnected_connectedComponentIn
    have hbu : B ⊆ F.U j := (connectedComponentIn_subset _ _).trans (F.k_sub j)
    have hb : B ⊆ F.K i := by
      intro z hz
      have he : F.f i z = F.f i y := by
        by_contra he
        obtain ⟨w, hw, hwz⟩ := F.hits i B hk hc
          ⟨z, hz, y, mem_connectedComponentIn (hs j hj), he⟩
        exact hn (F.sees i j _ hwz (hbu hw))
      change 1 ≤ F.f i z
      rw [he]
      exact hs i hi
    obtain ⟨⟨u, hu, hu'⟩, ⟨v, hv, hv'⟩⟩ := hcross j y hj
    have hu0 : g u = 0 := hg ⟨hb hu, subset_closure hu'⟩
    have hv1 : g v = 1 := hgl ⟨hb hv, subset_closure hv'⟩
    obtain ⟨z, hz, hnz⟩ := hgN B hk hc ⟨u, hu, v, hv, by rw [hu0, hv1]; norm_num⟩
    exact .inr (hnz j (hbu hz))
  obtain ⟨c, hcol⟩ := colors A count
  refine ⟨c, V, hv, hx, ?_⟩
  intro i j hij hne
  exact disjoint_left.mpr fun x hi hj ↦
    hne (hcol i j ⟨x, hi, hj⟩ ⟨x, hj, hi⟩ hij)

private theorem colored (F : Family p) : Colored p := by
  obtain ⟨c, hc⟩ := colors F.N F.count
  apply combine c
  intro n
  apply (F.restrict (e := (Subtype.val : {i | c i = n} → I)) Subtype.val_injective).clean_colored
  exact fun i j hij hji ↦ Subtype.ext (hc _ _ hij hji (i.property.trans j.property.symm))

end Family

/-- In a completely normal continuum, point-finite isolating neighbourhoods
refine to a countable union of families of disjoint neighbourhoods. -/
public theorem of_point_finite [T2Space X] [CompactSpace X] [PreconnectedSpace X]
    [CompletelyNormalSpace X] (p : I → X) {U : I → Set X} (ho : ∀ i, IsOpen (U i))
    (hp : ∀ i, p i ∈ U i) (hd : ∀ i j, i ≠ j → p j ∉ U i)
    (ht : ∀ x, {i | x ∈ U i}.Finite) : Colored p := by
  cases subsingleton_or_nontrivial I with
  | inl h =>
    exact ⟨fun _ ↦ 0, U, ho, hp, fun i j _ hn ↦ (hn (Subsingleton.elim i j)).elim⟩
  | inr h =>
    choose g hg hg' _ using fun i ↦ exists_continuous_zero_one_of_isClosed
      (ho i).isClosed_compl (isClosed_singleton (x := p i))
      (disjoint_singleton_right.mpr (not_not.mpr (hp i)))
    let f (i : I) (x : X) := 5 * g i x
    have hf (i : I) : Continuous (f i) := continuous_const.mul (g i).continuous
    have hz (i j : I) (hne : i ≠ j) : f i (p j) = 0 := by
      have he : g i (p j) = 0 := hg i (hd i j hne)
      simp [f, he]
    let V (i : I) := {x | 0 < f i x}
    have hV (i : I) : IsOpen (V i) := isOpen_lt continuous_const (hf i)
    have hv (x : X) : {i | x ∈ V i}.Finite := by
      refine (ht x).subset ?_
      intro i hi
      by_contra hn
      have he : g i x = 0 := hg i hn
      exact (show 0 < f i x from hi).ne (by simp [f, he])
    choose N hN hN' using fun i ↦ detect hV hv (hf i)
    let Z (i : I) := {x | ∀ j, x ∈ V j → j ∈ N i}
    have hcl (i : I) : IsClosed (Z i) := by
      rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
      intro x hx
      change ¬ ∀ j, x ∈ V j → j ∈ N i at hx
      push Not at hx
      obtain ⟨j, hj, hn⟩ := hx
      exact ⟨V j, fun _ h h' ↦ hn (h' j h), hV j, hj⟩
    apply Family.colored
    refine ⟨f, hf, ?_, hz, ?_, hv, N, hN, Z, hcl,
      fun _ j _ h h' ↦ h j h', fun i ↦ hN' i⟩
    · intro i
      have he : g i (p i) = 1 := hg' i rfl
      simp [f, he]
    intro i
    obtain ⟨j, hj⟩ := exists_ne i
    exact ⟨p j, hz i j hj.symm⟩

end TopologyByExample.OpenProblems.Resolved.ProfileOpenArms
