/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Topology.InductiveDimension.Classes
public import TopologyByExample.Spaces.RigidSplit.FanSwap
public import TopologyByExample.Spaces.RigidSplit.Group
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Abel
import Mathlib.Topology.Separation.Regular

/-!
# The Cantor group with the points of a rigid subgroup doubled

Let `G` be the rigid subgroup of the group of sequences of integers modulo two. For a sequence
`y ≠ 0` let `σ y` be the term of `y` that follows the first term different from zero. The space
`Split` consists of all pairs `(x, s)` of a sequence `x` and a function `s` on `G` with
`s g = σ (x + g)` for all `g ≠ x`. This is a compact zero-dimensional space. The projection to the
first coordinate is two-to-one over `G` and one-to-one over the complement of `G`.

Every point has a sequence of disjoint clopen sets that converges to it and whose `n`-th member is
the preimage of a cylinder that is given by the first `n + 2` terms. Translations by members of `G`
act on the space and interchange such preimages. Hence two different points can be interchanged by a
homeomorphism that fixes all points outside given neighbourhoods.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RigidSplit

open RigidGroup FanSwap

open Classical in
/-- The term of a sequence that follows the first term different from zero. -/
@[expose] public def sigma (y : Seq) : ZMod 2 :=
  if h : ∃ n, y n ≠ 0 then y (Nat.find h + 1) else 0

theorem sigma_eq {y : Seq} {n : ℕ} (h : ∀ i < n, y i = 0) (hn : y n ≠ 0) :
    sigma y = y (n + 1) := by
  have he : ∃ n, y n ≠ 0 := ⟨n, hn⟩
  rw [sigma, dite_eq_left he, (Nat.find_eq_iff he).2 ⟨hn, fun i hi ↦ by simp [h i hi]⟩]

theorem eventually_eq (y : Seq) (k : ℕ) : ∀ᶠ z in 𝓝 y, ∀ i < k, z i = y i := by
  refine (eventually_all_finite (finite_Iio k)).2 fun i _ ↦ ?_
  exact (isClopen_eq (continuous_apply i) (y i)).isOpen.mem_nhds rfl

theorem exists_first {x y : Seq} (h : x ≠ y) : ∃ n, (∀ i < n, x i = y i) ∧ x n ≠ y n := by
  have he : ∃ n, x n ≠ y n := ne_iff.1 h
  exact ⟨Nat.find he, fun i hi ↦ not_not.1 (Nat.find_min he hi), Nat.find_spec he⟩

theorem eventually_sigma {y : Seq} (h : y ≠ 0) : ∀ᶠ z in 𝓝 y, sigma z = sigma y := by
  obtain ⟨n, h1, h2⟩ := exists_first h
  filter_upwards [eventually_eq y (n + 2)] with z hz
  have h1' : ∀ i < n, y i = 0 := h1
  rw [sigma_eq h1' h2, sigma_eq (n := n), hz _ (by omega)]
  · intro i hi
    rw [hz i (by omega), h1 i hi, Pi.zero_apply]
  · rw [hz n (by omega)]
    exact h2

/-- The pairs of a sequence and a compatible function on the rigid subgroup. -/
@[expose] public def carrier : Set (Seq × (G → ZMod 2)) :=
  {p | ∀ g : G, p.1 ≠ g → p.2 g = sigma (p.1 + g)}

/-- The group of sequences with the points of the rigid subgroup doubled. -/
public abbrev Split : Type := carrier

theorem add_ne_zero {x y : Seq} (h : x ≠ y) : x + y ≠ 0 := by
  intro h1
  refine h ?_
  have := congrArg (· + y) h1
  simpa [add_assoc, add_self] using this

theorem isClosed_carrier : IsClosed carrier := by
  have : carrier = ⋂ g : G, {p | p.1 ≠ (g : Seq) → p.2 g = sigma (p.1 + g)} := by
    ext p
    simp [carrier]
  rw [this]
  refine isClosed_iInter fun g ↦ isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun p hp ↦ ?_)
  obtain ⟨h1, h2⟩ : p.1 ≠ g ∧ p.2 g ≠ sigma (p.1 + g) := by
    simpa [not_imp] using hp
  have hf : Tendsto (fun q : Seq × (G → ZMod 2) ↦ q.1 + g) (𝓝 p) (𝓝 (p.1 + g)) :=
    (continuous_fst.add continuous_const).tendsto p
  have hs : ∀ᶠ q : Seq × (G → ZMod 2) in 𝓝 p, q.2 g = p.2 g :=
    (isClopen_eq ((continuous_apply g).comp continuous_snd) (p.2 g)).isOpen.mem_nhds rfl
  filter_upwards [hf.eventually (eventually_sigma (add_ne_zero h1)), hs,
    (isOpen_ne.preimage continuous_fst).mem_nhds h1] with q h3 h4 h5 h6
  exact h2 (by rw [← h3, ← h4, h6 h5])

public instance : CompactSpace Split := isCompact_iff_compactSpace.1 isClosed_carrier.isCompact

public instance : T2Space Split := inferInstance

public instance : ZeroDimensionalSpace Split :=
  inferInstance

/-- The projection to the group of sequences. -/
@[expose] public def proj (p : Split) : Seq := p.val.1

public theorem continuous_proj : Continuous proj := continuous_fst.comp continuous_subtypeVal

/-- The value that distinguishes the two points over a member of the rigid subgroup. -/
@[expose] public def side (p : Split) : ZMod 2 := by
  classical exact if h : proj p ∈ G then p.val.2 ⟨proj p, h⟩ else 0

theorem side_eq {p : Split} (h : proj p ∈ G) : side p = p.val.2 ⟨proj p, h⟩ := dite_eq_left h

public theorem side_eq_zero {p : Split} (h : proj p ∉ G) : side p = 0 := dite_eq_right h

public theorem split_ext {p q : Split} (h1 : proj p = proj q) (h2 : side p = side q) : p = q := by
  refine Subtype.ext (Prod.ext h1 (funext fun g ↦ ?_))
  by_cases hg : proj p = g
  · have hp : proj p ∈ G := hg ▸ g.property
    have hq : proj q ∈ G := h1 ▸ hp
    rw [side_eq hp, side_eq hq] at h2
    have e1 : g = ⟨proj p, hp⟩ := Subtype.ext hg.symm
    have e2 : g = ⟨proj q, hq⟩ := Subtype.ext (hg.symm.trans h1)
    calc p.val.2 g = p.val.2 ⟨proj p, hp⟩ := by rw [← e1]
      _ = q.val.2 ⟨proj q, hq⟩ := h2
      _ = q.val.2 g := by rw [← e2]
  · rw [p.property g hg, q.property g (fun h ↦ hg (h1.trans h))]
    exact congrArg (fun x ↦ sigma (x + g)) h1

/-- The point over a sequence with a given side. -/
@[expose] public def pt (x : Seq) (i : ZMod 2) : Split := by
  classical exact ⟨(x, fun g ↦ if x = g then i else sigma (x + g)), fun g hg ↦ ite_eq_right hg⟩

@[simp] public theorem proj_pt (x : Seq) (i : ZMod 2) : proj (pt x i) = x := by
  rfl

public theorem side_pt {x : Seq} (hx : x ∈ G) (i : ZMod 2) : side (pt x i) = i := by
  rw [side_eq (p := pt x i) hx]
  exact ite_eq_left rfl

public theorem pt_ne {x : Seq} (hx : x ∈ G) : pt x 0 ≠ pt x 1 := by
  intro h
  have := congrArg side h
  rw [side_pt hx, side_pt hx] at this
  exact absurd this (by decide)

/-- One of the two points over the zero sequence. -/
@[expose] public def base : Split := pt 0 0

/-- Every point is one of the two points over its projection. -/
public theorem eq_pt (p : Split) : p = pt (proj p) 0 ∨ p = pt (proj p) 1 := by
  by_cases h : proj p ∈ G
  · have h1 : ∀ u : ZMod 2, u = 0 ∨ u = 1 := by decide
    rcases h1 (side p) with h2 | h2
    · exact .inl (split_ext rfl (h2.trans (side_pt h _).symm))
    · exact .inr (split_ext rfl (h2.trans (side_pt h _).symm))
  · refine .inl (split_ext rfl ?_)
    rw [side_eq_zero h, side_eq_zero (p := pt (proj p) 0) h]

/-- Outside the rigid subgroup there is only one point over a sequence. -/
public theorem eq_of_proj {p q : Split} (h : proj p = proj q) (hp : proj p ∉ G) : p = q :=
  split_ext h (by rw [side_eq_zero hp, side_eq_zero (h ▸ hp)])

/-- The translation by a member of the rigid subgroup. -/
def shiftFun (h : G) (p : Split) : Split :=
  ⟨(p.val.1 + h, fun g ↦ p.val.2 (g + h)), fun g hg ↦ by
    have h1 : p.val.1 ≠ ((g + h : G) : Seq) := by
      intro h1
      refine hg ?_
      change p.val.1 + h = g
      rw [h1, AddSubgroup.coe_add, add_assoc, add_self, add_zero]
    change p.val.2 (g + h) = sigma (p.val.1 + h + g)
    rw [p.property _ h1, AddSubgroup.coe_add]
    congr 1
    abel⟩

theorem shiftFun_shiftFun (h : G) (p : Split) : shiftFun h (shiftFun h p) = p := by
  have hh (g : G) : g + h + h = g := by
    refine Subtype.ext ?_
    rw [AddSubgroup.coe_add, AddSubgroup.coe_add, add_assoc, add_self, add_zero]
  refine Subtype.ext (Prod.ext ?_ (funext fun g ↦ ?_))
  · change p.val.1 + h + h = p.val.1
    rw [add_assoc, add_self, add_zero]
  · exact congrArg p.val.2 (hh g)

theorem continuous_shiftFun (h : G) : Continuous (shiftFun h) := by
  refine Continuous.subtype_mk (.prodMk ?_ ?_) _
  · exact continuous_proj.add continuous_const
  · exact continuous_pi fun g ↦
      (continuous_apply (g + h)).comp (continuous_snd.comp continuous_subtypeVal)

/-- The translation by a member of the rigid subgroup as a homeomorphism. -/
def shift (h : G) : Split ≃ₜ Split where
  toEquiv := (show Involutive (shiftFun h) from shiftFun_shiftFun h).toPerm _
  continuous_toFun := continuous_shiftFun h
  continuous_invFun := continuous_shiftFun h

/-- The preimage of the cylinder given by the first `k` terms of a sequence. -/
@[expose] public def cylinder (c : Seq) (k : ℕ) : Set Split := {q | ∀ i < k, proj q i = c i}

public theorem isClopen_cylinder (c : Seq) (k : ℕ) : IsClopen (cylinder c k) := by
  have : cylinder c k = ⋂ i ∈ Iio k, {q | proj q i = c i} := by
    ext q
    simp [cylinder]
  rw [this]
  exact (finite_Iio k).isClopen_biInter fun i _ ↦
    isClopen_eq ((continuous_apply i).comp continuous_proj) (c i)

/-- The sequence that determines the `n`-th member of the fan at a point. -/
def center (p : Split) (n : ℕ) : Seq := by
  classical exact if proj p ∈ G then proj p + Pi.single n 1 + Pi.single (n + 1) (side p)
    else proj p + Pi.single (n + 1) 1

/-- The members of the fan at a point. -/
def piece (p : Split) (n : ℕ) : Set Split := cylinder (center p n) (n + 2)

theorem mem_piece {p : Split} (h : proj p ∈ G) {n : ℕ} {q : Split} : q ∈ piece p n ↔
    (∀ i < n, proj q i = proj p i) ∧ proj q n = proj p n + 1 ∧
      proj q (n + 1) = proj p (n + 1) + side p := by
  have h1 {i : ℕ} (hi : i < n) : center p n i = proj p i := by
    simp [center, h, show i ≠ n by omega, show i ≠ n + 1 by omega]
  have h2 : center p n n = proj p n + 1 := by simp [center, h]
  have h3 : center p n (n + 1) = proj p (n + 1) + side p := by simp [center, h]
  constructor
  · intro hq
    exact ⟨fun i hi ↦ (hq i (by omega)).trans (h1 hi), (hq n (by omega)).trans h2,
      (hq (n + 1) (by omega)).trans h3⟩
  · rintro ⟨h4, h5, h6⟩ i hi
    rcases lt_or_ge i n with h7 | h7
    · rw [h4 i h7, h1 h7]
    · obtain rfl | rfl : i = n ∨ i = n + 1 := by omega
      · rw [h5, h2]
      · rw [h6, h3]

theorem mem_piece' {p : Split} (h : proj p ∉ G) {n : ℕ} {q : Split} : q ∈ piece p n ↔
    (∀ i < n + 1, proj q i = proj p i) ∧ proj q (n + 1) = proj p (n + 1) + 1 := by
  have h1 {i : ℕ} (hi : i < n + 1) : center p n i = proj p i := by
    simp [center, h, show i ≠ n + 1 by omega]
  have h2 : center p n (n + 1) = proj p (n + 1) + 1 := by simp [center, h]
  constructor
  · intro hq
    exact ⟨fun i hi ↦ (hq i (by omega)).trans (h1 hi), (hq (n + 1) (by omega)).trans h2⟩
  · rintro ⟨h4, h5⟩ i hi
    rcases lt_or_ge i (n + 1) with h7 | h7
    · rw [h4 i h7, h1 h7]
    · obtain rfl : i = n + 1 := by omega
      rw [h5, h2]

theorem ne_iff_add_one {u v : ZMod 2} : u ≠ v ↔ u = v + 1 := by
  revert u v
  decide

theorem self_ne_add_one {u : ZMod 2} : u ≠ u + 1 := by
  revert u
  decide

theorem add_eq_iff {u v w : ZMod 2} : u + v = w ↔ u = v + w := by
  revert u v w
  decide

theorem value_eq {p q : Split} (h : proj p ∈ G) {n : ℕ} (h1 : ∀ i < n, proj q i = proj p i)
    (h2 : proj q n = proj p n + 1) :
    q.val.2 ⟨proj p, h⟩ = proj q (n + 1) + proj p (n + 1) := by
  have h3 : proj q ≠ proj p := fun h3 ↦ self_ne_add_one ((congrFun h3 n).symm.trans h2)
  rw [q.property ⟨proj p, h⟩ h3]
  refine sigma_eq (y := proj q + proj p) (n := n) (fun i hi ↦ ?_) ?_
  · rw [Pi.add_apply, h1 i hi]
    exact CharTwo.add_self_eq_zero _
  · rw [Pi.add_apply, h2, ne_eq, add_eq_iff, add_zero]
    exact fun h ↦ self_ne_add_one h.symm

theorem fan (p : Split) : Fan p (piece p) where
  clopen n := isClopen_cylinder _ _
  disjoint m n x hm hn := by
    wlog h : m < n generalizing m n
    · rcases lt_or_eq_of_le (not_lt.1 h) with h | h
      · exact (this n m hn hm h).symm
      · exact h.symm
    exfalso
    by_cases hp : proj p ∈ G
    · rw [mem_piece hp] at hm hn
      exact self_ne_add_one ((hn.1 m h).symm.trans hm.2.1)
    · rw [mem_piece' hp] at hm hn
      exact self_ne_add_one ((hn.1 (m + 1) (by omega)).symm.trans hm.2)
  notMem n h := by
    by_cases hp : proj p ∈ G
    · exact self_ne_add_one ((mem_piece hp).1 h).2.1
    · exact self_ne_add_one ((mem_piece' hp).1 h).2
  tail m := by
    by_cases hp : proj p ∈ G
    · have : insert p (⋃ n ≥ m, piece p n) =
          cylinder (proj p) m ∩ {q | q.val.2 ⟨proj p, hp⟩ = side p} := by
        ext q
        simp only [mem_insert_iff, mem_iUnion, exists_prop, mem_inter_iff, mem_ofPred_eq]
        constructor
        · rintro (rfl | ⟨n, hn, hq⟩)
          · exact ⟨fun i _ ↦ rfl, (side_eq hp).symm⟩
          · rw [mem_piece hp] at hq
            refine ⟨fun i hi ↦ hq.1 i (by omega), ?_⟩
            rw [value_eq hp hq.1 hq.2.1, add_eq_iff, hq.2.2]
        · rintro ⟨h1, h2⟩
          by_cases h3 : proj q = proj p
          · refine .inl (split_ext h3 ?_)
            rw [← h2, side_eq (h3 ▸ hp)]
            have h4 : (⟨proj q, h3 ▸ hp⟩ : G) = ⟨proj p, hp⟩ := Subtype.ext h3
            rw [h4]
          · obtain ⟨n, h4, h5⟩ := exists_first h3
            rw [ne_iff_add_one] at h5
            refine .inr ⟨n, not_lt.1 fun hn ↦ ?_, (mem_piece hp).2 ⟨h4, h5, ?_⟩⟩
            · exact self_ne_add_one ((h1 n hn).symm.trans h5)
            · rw [← add_eq_iff, ← value_eq hp h4 h5, h2]
      rw [this]
      have hc : Continuous fun q : Split ↦ q.val.2 ⟨proj p, hp⟩ :=
        (continuous_apply _).comp (continuous_snd.comp continuous_subtypeVal)
      exact (isClopen_cylinder _ _).inter (isClopen_eq hc (side p))
    · have : insert p (⋃ n ≥ m, piece p n) = cylinder (proj p) (m + 1) := by
        ext q
        simp only [mem_insert_iff, mem_iUnion, exists_prop]
        constructor
        · rintro (rfl | ⟨n, hn, hq⟩)
          · exact fun i _ ↦ rfl
          · rw [mem_piece' hp] at hq
            exact fun i hi ↦ hq.1 i (by omega)
        · intro h1
          by_cases h3 : proj q = proj p
          · exact .inl (eq_of_proj h3 (h3 ▸ hp))
          · obtain ⟨n, h4, h5⟩ := exists_first h3
            have hn : m + 1 ≤ n := not_lt.1 fun hn ↦ h5 (h1 n hn)
            obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
            exact .inr ⟨n, by omega, (mem_piece' hp).2 ⟨h4, ne_iff_add_one.1 h5⟩⟩
      rw [this]
      exact isClopen_cylinder _ _

/-- Every neighbourhood of a point contains the preimage of a cylinder. -/
public theorem exists_cylinder {p : Split} {U : Set Split} (hU : U ∈ 𝓝 p) :
    ∃ c k, cylinder c k ⊆ U := by
  obtain ⟨m, hm⟩ := (fan p).exists_subset hU
  refine ⟨_, _, (fun q hq ↦ hm (.inr ?_) : piece p m ⊆ U)⟩
  simp only [mem_iUnion]
  exact ⟨m, le_rfl, hq⟩

/-- Every neighbourhood of a point contains a neighbourhood that separates only the two points
over the same sequence. -/
public theorem exists_saturated {p : Split} {U : Set Split} (hU : U ∈ 𝓝 p) :
    ∃ V ∈ 𝓝 p, V ⊆ U ∧ ∀ q r, proj q = proj r → proj q ≠ proj p → q ∈ V → r ∈ V := by
  obtain ⟨m, hm⟩ := (fan p).exists_subset hU
  refine ⟨_, ((fan p).tail m).isOpen.mem_nhds (mem_insert _ _), hm, fun q r h1 h2 h3 ↦ ?_⟩
  simp only [mem_insert_iff, mem_iUnion, exists_prop] at h3 ⊢
  rcases h3 with rfl | ⟨n, hn, hq⟩
  · exact absurd rfl h2
  · exact .inr ⟨n, hn, fun i hi ↦ h1 ▸ hq i hi⟩

/-- Every member of the rigid subgroup acts on the space by a homeomorphism of order two. -/
public theorem exists_translate {g : Seq} (hg : g ∈ G) :
    ∃ h : Split ≃ₜ Split, (∀ x, h (h x) = x) ∧ ∀ x, proj (h x) = proj x + g :=
  ⟨shift ⟨g, hg⟩, fun x ↦ shiftFun_shiftFun _ x, fun _ ↦ rfl⟩

/-- The translation by a member `g` of the rigid subgroup adds `g` to the sequence and translates
the function on the subgroup. It is a homeomorphism of order two. -/
public theorem exists_translation_apply (g : G) :
    ∃ T : Split ≃ₜ Split, (∀ x, T (T x) = x) ∧
      ∀ x, proj (T x) = proj x + g ∧ ∀ a : G, (T x).val.2 a = x.val.2 (a + g) :=
  ⟨shift g, fun x ↦ shiftFun_shiftFun _ x, fun _ ↦ ⟨rfl, fun _ ↦ rfl⟩⟩

/-- Two different points are interchanged by a homeomorphism of order two. A point that is moved
lies in one of two given neighbourhoods and its image in the other one. Unless it is one of the two
points, it is moved by a translation that does not belong to a given countable set. -/
public theorem exists_swap_displaced {p q : Split} (hpq : p ≠ q) {U V : Set Split} (hU : U ∈ 𝓝 p)
    (hV : V ∈ 𝓝 q) {N : Set Seq} (hN : N.Countable) :
    ∃ h : Split ≃ₜ Split, h p = q ∧ h q = p ∧ (∀ x, h (h x) = x) ∧ ∀ x, h x = x ∨
      ((x ∈ U ∧ h x ∈ V) ∨ (x ∈ V ∧ h x ∈ U)) ∧
        (x = p ∨ x = q ∨ ∃ a ∉ N, proj (h x) = proj x + a) := by
  choose H hH hHN hHe using fun n ↦ exists_mem_cylinder (center p n + center q n) (n + 2) hN
  have hAB (n : ℕ) (x : Split) (hx : x ∈ piece p n) : shift ⟨H n, hH n⟩ x ∈ piece q n :=
    fun i hi ↦ by
      change proj x i + H n i = _
      rw [hHe n i hi, hx i hi, Pi.add_apply, ← add_assoc, CharTwo.add_self_eq_zero, zero_add]
  have hBA (n : ℕ) (x : Split) (hx : x ∈ piece q n) : shift ⟨H n, hH n⟩ x ∈ piece p n :=
    fun i hi ↦ by
      change proj x i + H n i = _
      rw [hHe n i hi, hx i hi, Pi.add_apply, add_comm, add_assoc, CharTwo.add_self_eq_zero,
        add_zero]
  obtain ⟨h, h1, h2, h3, h4⟩ := FanSwap.exists_swap_full hpq (fan p) (fan q)
    (fun n ↦ shift ⟨H n, hH n⟩) (fun n x ↦ shiftFun_shiftFun _ x) hAB hBA hU hV
  refine ⟨h, h1, h2, h3, fun x ↦ (h4 x).imp_right fun ⟨h5, h6⟩ ↦ ⟨h5, ?_⟩⟩
  exact h6.imp_right (Or.imp_right fun ⟨n, hn⟩ ↦ ⟨H n, hHN n, congrArg proj hn⟩)

/-- Two different points are interchanged by a homeomorphism that fixes all points outside given
neighbourhoods. -/
public theorem exists_swap {p q : Split} (hpq : p ≠ q) {U V : Set Split} (hU : U ∈ 𝓝 p)
    (hV : V ∈ 𝓝 q) :
    ∃ h : Split ≃ₜ Split, h p = q ∧ h q = p ∧ ∀ x, x ∉ U → x ∉ V → h x = x := by
  obtain ⟨h, h1, h2, -, h3⟩ := exists_swap_displaced hpq hU hV countable_empty
  exact ⟨h, h1, h2, fun x hx hx' ↦ (h3 x).resolve_right fun h4 ↦
    h4.1.elim (fun h ↦ hx h.1) fun h ↦ hx' h.1⟩

/-- Every point has a sequence of disjoint clopen sets that converges to it. -/
public theorem exists_fan (p : Split) : ∃ A : ℕ → Set Split, Fan p A ∧ ∀ n, (A n).Nonempty :=
  ⟨piece p, fan p, fun n ↦ ⟨pt (center p n) 0, fun _ _ ↦ rfl⟩⟩

/-- The cylinders are clopen. Every point `p` is the limit of a sequence of disjoint cylinders, the
`n`-th of which has length `n + 2`: with `p`, the members of the sequence from an index on form a
clopen set, and these sets are a neighbourhood base at `p`. So the space is first countable and has
no isolated points, and every nonempty open set contains a cylinder. -/
public theorem convergent_sets :
    (∀ c k, IsClopen (cylinder c k)) ∧
    (∀ p : Split, ∃ A : ℕ → Set Split, (∀ n, ∃ c, A n = cylinder c (n + 2)) ∧
      (∀ m n, m ≠ n → Disjoint (A m) (A n)) ∧ (∀ n, p ∉ A n) ∧
      (∀ m, IsClopen (insert p (⋃ n ≥ m, A n))) ∧
      (𝓝 p).HasBasis (fun _ : ℕ ↦ True) fun m ↦ insert p (⋃ n ≥ m, A n)) ∧
    FirstCountableTopology Split ∧ (∀ p : Split, ¬IsOpen {p}) ∧
    ∀ U : Set Split, IsOpen U → U.Nonempty → ∃ c k, cylinder c k ⊆ U := by
  have hb (p : Split) : (𝓝 p).HasBasis (fun _ : ℕ ↦ True) fun m ↦
      insert p (⋃ n ≥ m, piece p n) :=
    ⟨fun U ↦ ⟨fun hU ↦ ((fan p).exists_subset hU).imp fun _ h ↦ ⟨trivial, h⟩, fun ⟨m, _, h⟩ ↦
      mem_of_superset (((fan p).tail m).isOpen.mem_nhds (mem_insert _ _)) h⟩⟩
  refine ⟨isClopen_cylinder, fun p ↦ ⟨piece p, fun n ↦ ⟨center p n, rfl⟩, fun m n hmn ↦
    disjoint_left.2 fun x hx hx' ↦ hmn ((fan p).disjoint m n x hx hx'), (fan p).notMem,
    (fan p).tail, hb p⟩, ⟨fun p ↦ (hb p).isCountablyGenerated⟩, fun p hp ↦ ?_,
    fun U hU ⟨p, hp⟩ ↦ exists_cylinder (hU.mem_nhds hp)⟩
  obtain ⟨m, hm⟩ := (fan p).exists_subset (hp.mem_nhds rfl)
  have h1 : pt (center p m) 0 ∈ piece p m := fun _ _ ↦ rfl
  have h2 : pt (center p m) 0 = p := hm (.inr (mem_iUnion₂.2 ⟨m, le_rfl, h1⟩))
  rw [h2] at h1
  exact (fan p).notMem m h1

end TopologyByExample.RigidSplit
