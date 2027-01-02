/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HeDcpo

/-!
# Selecting countable blocks in the rational-height version of He's dcpo

Under CH, use each rank for just one countable request. A request either
inserts a single point with a prescribed strict upper set, or a sequence with
prescribed heights and external upper sets. Only requests referring to earlier
points are needed. The selected points form an upper set, with only countably
many points in each bounded interval of ranks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.SequentialScott

open He HeDcpo

/-- The closure requirements on the points that we keep. -/
structure Selected (X : Set HeDcpo) : Prop where
  /-- No successors of a chosen point are lost. -/
  upper : IsUpperSet X
  /-- Each bounded segment of ranks contains only countably many selected points. -/
  thin : ∀ b : Rank, {x ∈ X | x.rk < b}.Countable
  /-- Realise all specified parameter points arbitrarily far up the ranks. -/
  cofinal : ∀ {s : ℚ} (v : Param s), v.E ⊆ X → ∀ b : Rank,
    ∃ x ∈ X, ∃ a > b, Label s a v.E x
  /-- Realise countable chains which can be put at any sufficiently late stage. -/
  chain : ∀ (t : ℕ → ℚ) (A : ℕ → Set HeDcpo),
    (∀ i, A i ⊆ X) → (∀ i, (A i).Countable) →
    (∃ b, ∀ a ≥ b, Plan a t A) →
    ∃ f : ℕ → HeDcpo, range f ⊆ X ∧ ∃ a, Copy a t A f

namespace Selected

variable {X : Set HeDcpo}

theorem label (h : Selected X) {s : ℚ} (v : Param s) (hv : v.E ⊆ X) :
    ∃ x ∈ X, ∃ a, Label s a v.E x := by
  obtain ⟨x, hx, a, _, hl⟩ := h.cofinal v hv (Classical.arbitrary Rank)
  exact ⟨x, hx, a, hl⟩

/-- Maximal points at every height occur at arbitrarily large ranks. -/
theorem high (h : Selected X) (s : ℚ) (b : Rank) :
    ∃ x ∈ X, ∃ a > b, Label s a ∅ x :=
  h.cofinal (s := s) ⟨fun _ ↦ ∅, ∅, fun _ ↦ by simp,
    isUpperSet_empty, by simp, by simp⟩ (empty_subset _) b

/-- Every upper cone in the selected space is countable. -/
theorem cone_countable (h : Selected X) {x : HeDcpo} (hx : x ∈ X) :
    (Ici x).Countable := by
  obtain ⟨a, ha⟩ := later fun _ ↦ x.rk
  exact Set.Countable.mono (s₂ := {y ∈ X | y.rk < a})
    (fun _ hy ↦ ⟨h.upper hy hx, (rk_anti hy).trans_lt (ha 0)⟩) (h.thin a)

end Selected

/-- Countably many countable lists of references to earlier ranks. -/
private abbrev Addresses := ℕ → ℕ → Option (Rank × ℕ)

private abbrev Request := Bool × (ℕ → ℚ) × Addresses

private theorem seq_card {Y : Type} (h : #Y ≤ 𝔠) : #(ℕ → Y) ≤ 𝔠 := by
  rw [mk_arrow, lift_id, lift_id, mk_nat]
  exact (power_le_power_right h).trans_eq continuum_power_aleph0

private theorem prod_card {Y Z : Type} (h : #Y ≤ 𝔠) (k : #Z ≤ 𝔠) :
    #(Y × Z) ≤ 𝔠 := by
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' h k).trans_eq (mul_eq_self aleph0_lt_continuum.le)

private theorem rank_card (hCH : Cardinal.continuum.{0} = ℵ₁) : #Rank = 𝔠 := by
  rw [card_rank]
  refine le_antisymm ?_ (hCH.trans_le (aleph_one_le_iff.mpr uncountable_κ))
  have hsmall (x : Path) : Small {x} := by
    intro n
    refine ⟨fun _ k ↦ {x k}, fun _ k ↦ ?_, ?_⟩
    · rw [Finset.card_singleton]
      exact Nat.one_le_two_pow
    · rintro _ rfl
      exact ⟨0, Eventually.of_forall fun _ ↦ Finset.mem_singleton_self _⟩
  have hnot : ¬He.Small Set.univ := by
    intro h
    apply hierarchy.choose_spec.2.2
    intro n
    obtain ⟨M, hm, hc⟩ := h n
    exact ⟨M, hm, fun x _ ↦ hc x trivial⟩
  have hp : #Path ≤ 𝔠 := by
    have hinj : Function.Injective (fun p : Path ↦ fun n ↦ (p n).val) :=
      fun _ _ he ↦ funext fun n ↦ Fin.ext (congrFun he n)
    exact (mk_le_of_injective hinj).trans (seq_card (mk_nat.trans_le aleph0_lt_continuum.le))
  refine le_trans (b := #(range (fun x : Path ↦ ({x} : Set Path)))) ?_
    (mk_range_le.trans hp)
  refine csInf_le' ⟨_, ?_, ?_, rfl⟩
  · rintro _ ⟨x, rfl⟩
    exact hsmall x
  · rwa [show ⋃₀ range (fun x : Path ↦ ({x} : Set Path)) = Set.univ from
      eq_univ_of_forall fun x ↦ ⟨_, mem_range_self x, rfl⟩]

private theorem small_initial (hCH : Cardinal.continuum.{0} = ℵ₁) (a : Rank) :
    (Iio a).Countable := by
  have he : Cardinal.ord #Rank = typeLT Rank := by
    rw [card_rank, Ordinal.type_toType]
  exact le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp
    ((mk_Iio_lt a he).trans_eq ((rank_card hCH).trans hCH)))

private theorem schedule (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ∃ q : Rank → Request, ∀ t b, ∃ a > b, q a = t := by
  have hc : ∀ Y : Type, Countable Y → #Y ≤ 𝔠 :=
    fun _ _ ↦ mk_le_aleph0.trans aleph0_lt_continuum.le
  have hr := (rank_card hCH).le
  have hs : #(Option (Rank × ℕ)) ≤ 𝔠 := by
    rw [mk_option]
    exact (add_le_add (prod_card hr (hc ℕ inferInstance)) (le_refl 1)).trans_eq
      (add_eq_left aleph0_lt_continuum.le (one_lt_aleph0.trans aleph0_lt_continuum).le)
  have he : #(Request × Rank) ≤ #Rank := by
    rw [rank_card hCH]
    exact prod_card (prod_card (hc Bool inferInstance)
      (prod_card (seq_card (hc ℚ inferInstance)) (seq_card (seq_card hs)))) hr
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp he
  let q := Function.extend e Prod.fst (fun _ ↦ (false, fun _ ↦ 0, fun _ _ ↦ none))
  refine ⟨q, fun t b ↦ ?_⟩
  have hb : (Iic b).Countable :=
    (show Iic b = insert b (Iio b) from by
      ext x
      change x ≤ b ↔ x = b ∨ x < b
      exact le_iff_eq_or_lt).symm ▸
      (small_initial hCH b).insert b
  have hi : Function.Injective (fun a ↦ e (t, a)) :=
    fun _ _ h ↦ (Prod.mk.inj (e.injective h)).2
  have hex : ∃ a, b < e (t, a) := by
    by_contra! h
    have hh : (Set.univ : Set Rank).Countable :=
      Set.Countable.mono (fun a _ ↦ show e (t, a) ∈ Iic b from h a) (Set.Countable.preimage hb hi)
    have hh' := le_aleph0_iff_set_countable.mpr hh
    rw [Cardinal.mk_univ, rank_card hCH] at hh'
    exact aleph0_lt_continuum.not_ge hh'
  obtain ⟨a, ha⟩ := hex
  exact ⟨_, ha, e.injective.extend_apply _ _ _⟩


private def refs (a : Rank) (P : ∀ b : Rank, b < a → ℕ → HeDcpo) (R : Addresses)
    (i : ℕ) : Set HeDcpo :=
  {x | ∃ k b n, ∃ hb : b < a, R i k = some (b, n) ∧ P b hb n = x}

private structure Response (a : Rank) (h : Bool) (t : ℕ → ℚ)
    (A : ℕ → Set HeDcpo) (f : ℕ → HeDcpo) : Prop where
  rank : ∀ i, (f i).rk = a
  upper : ∀ i y, f i ≤ y → y ∈ range f ∨ ∃ j, y ∈ A j
  single : h = false → (∃ x, Label (t 0) a (A 0) x) → Label (t 0) a (A 0) (f 0)
  chain : h = true → Plan a t A → Copy a t A f

private theorem respond (a : Rank) (h : Bool) (t : ℕ → ℚ) (A : ℕ → Set HeDcpo) :
    ∃ f : ℕ → HeDcpo, Response a h t A f := by
  by_cases h₀ : h = false ∧ ∃ x, Label (t 0) a (A 0) x
  · obtain ⟨rfl, x, hx⟩ := h₀
    refine ⟨fun _ ↦ x, fun _ ↦ hx.rank, ?_, fun _ _ ↦ hx, by simp⟩
    intro i y hy
    rcases (hx.cone y).mp hy with rfl | hy
    · exact Or.inl ⟨0, rfl⟩
    exact Or.inr ⟨0, hy⟩
  by_cases h₁ : h = true ∧ Plan a t A
  · obtain ⟨rfl, hp⟩ := h₁
    obtain ⟨f, hf⟩ := hp.realize
    refine ⟨f, hf.rank, ?_, by simp, fun _ _ ↦ hf⟩
    intro i y hy
    rcases (hf.up i y).mp hy with ⟨j, _, rfl⟩ | hy
    · exact Or.inl (mem_range_self j)
    exact Or.inr ⟨i, hy⟩
  obtain ⟨x, hx⟩ := maximal_point 0 a
  refine ⟨fun _ ↦ x, fun _ ↦ hx.rank, ?_, fun he hs ↦ (h₀ ⟨he, hs⟩).elim,
    fun he hp ↦ (h₁ ⟨he, hp⟩).elim⟩
  intro i y hy
  exact Or.inl ⟨0, ((hx.cone y).mp hy).resolve_right (by simp)⟩

private def blocks (q : Rank → Request) : Rank → ℕ → HeDcpo :=
  wellFounded_lt.fix fun a P ↦
    (respond a (q a).1 (q a).2.1 (refs a P (q a).2.2)).choose

private theorem response (q : Rank → Request) (a : Rank) :
    Response a (q a).1 (q a).2.1 (refs a (fun b _ ↦ blocks q b) (q a).2.2) (blocks q a) := by
  conv_rhs => rw [blocks, WellFounded.fix_eq]
  exact (respond _ _ _ _).choose_spec

private def pool (q : Rank → Request) : Set HeDcpo := ⋃ a, range (blocks q a)

private theorem pool_upper (q : Rank → Request) : IsUpperSet (pool q) := by
  intro x y h hx
  obtain ⟨a, i, rfl⟩ := mem_iUnion.mp hx
  rcases (response q a).upper i y h with h | ⟨_, _, b, n, _, _, rfl⟩
  · exact mem_iUnion.mpr ⟨a, h⟩
  exact mem_iUnion.mpr ⟨b, n, rfl⟩

private theorem pool_thin (hCH : Cardinal.continuum.{0} = ℵ₁)
    (q : Rank → Request) (b : Rank) :
    {x ∈ pool q | x.rk < b}.Countable := by
  have hc : (⋃ a ∈ Iio b, range (blocks q a)).Countable :=
    (small_initial hCH b).biUnion fun a _ ↦ countable_range _
  apply Set.Countable.mono _ hc
  rintro x ⟨hx, h⟩
  obtain ⟨a, i, rfl⟩ := mem_iUnion.mp hx
  exact mem_iUnion₂.mpr ⟨a, ((response q a).rank i).symm.trans_lt h, mem_range_self i⟩

private theorem encode (q : Rank → Request) {D : Set HeDcpo} (hd : D ⊆ pool q)
    (hc : D.Countable) :
    ∃ g : ℕ → Option (Rank × ℕ), ∀ x, x ∈ D ↔
      ∃ k b n, g k = some (b, n) ∧ blocks q b n = x := by
  rcases D.eq_empty_or_nonempty with rfl | hn
  · exact ⟨fun _ ↦ none, by simp⟩
  obtain ⟨f, rfl⟩ := hc.exists_eq_range hn
  choose b i he using fun k ↦ mem_iUnion.mp (hd (mem_range_self k))
  refine ⟨fun k ↦ some (b k, i k), ?_⟩
  intro x
  constructor
  · rintro ⟨k, rfl⟩
    exact ⟨k, _, _, rfl, he k⟩
  rintro ⟨k, c, n, h, rfl⟩
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Option.some.inj h)
  exact ⟨k, (he k).symm⟩


private theorem fulfill {q : Rank → Request} (hq : ∀ t b, ∃ a > b, q a = t)
    (h : Bool) (t : ℕ → ℚ) (A : ℕ → Set HeDcpo) (hs : ∀ i, A i ⊆ pool q)
    (hc : ∀ i, (A i).Countable) (b : Rank) (hb : ∀ i, ∀ x ∈ A i, x.rk < b) :
    ∃ a > b, Response a h t A (blocks q a) := by
  choose R hR using fun i ↦ encode q (hs i) (hc i)
  obtain ⟨a, ha, he⟩ := hq (h, t, R) b
  have heq : refs a (fun r _ ↦ blocks q r) R = A := by
    funext i
    ext x
    constructor
    · rintro ⟨k, c, n, _, hr, hx⟩
      exact (hR i x).mpr ⟨k, c, n, hr, hx⟩
    intro hx
    obtain ⟨k, c, n, hr, rfl⟩ := (hR i x).mp hx
    exact ⟨k, c, n, ((response q c).rank n).symm.trans_lt ((hb _ _ hx).trans ha), hr, rfl⟩
  have hf := response q a
  rw [he] at hf
  exact ⟨a, ha, heq ▸ (show Response a h t (refs a (fun r _ ↦ blocks q r) R) _ from hf)⟩

/-- CH permits one countable block at each rank, repeating every
countable request cofinally often. -/
theorem selected_exists (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ∃ X : Set HeDcpo, Selected X := by
  obtain ⟨q, hq⟩ := schedule hCH
  refine ⟨pool q, pool_upper q, pool_thin hCH q, ?_, ?_⟩
  · intro s v hv r
    obtain ⟨b, hb⟩ := bound v.ok
    have hr (x) (hx : x ∈ v.E) : x.rk < b :=
      hb x.rk x.ht fun j k ↦ v.good.fits x hx (x.ht, j, k) rfl
    have hc : v.E.Countable :=
      Set.Countable.mono (s₂ := {x ∈ pool q | x.rk < b})
        (fun x hx ↦ ⟨hv hx, hr x hx⟩) (pool_thin hCH q b)
    obtain ⟨a, ha, hf⟩ := fulfill hq false (fun _ ↦ s) (fun _ ↦ v.E)
      (fun _ ↦ hv) (fun _ ↦ hc) (max b r) (fun _ x h ↦ (hr x h).trans_le (le_max_left _ _))
    obtain ⟨x, hx, _⟩ := label_exists v.ok v.good a fun x h ↦
      (hr x h).trans ((le_max_left _ _).trans_lt ha)
    exact ⟨_, mem_iUnion.mpr ⟨a, mem_range_self 0⟩, a,
      (le_max_right _ _).trans_lt ha, hf.single rfl ⟨x, hx⟩⟩
  · rintro t A hs hc ⟨b, hb⟩
    obtain ⟨a, ha, hf⟩ := fulfill hq true t A hs hc b (hb b le_rfl).rank
    exact ⟨_, subset_iUnion (fun c ↦ range (blocks q c)) a, a, hf.chain rfl (hb a ha.le)⟩

end TopologyByExample.SequentialScott
