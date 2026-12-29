/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import Mathlib.Data.Nat.Pairing
import Mathlib.Order.Filter.Finite

/-!
# The sequential fan in countable sequential groups

In a non-Fréchet sequential group take a sequence of sequential limits escaping
the sequential closure of a set. Translating the witnessing sequences gives rows
converging to the identity with no convergent diagonal there. In a countable
group one can thin these rows so that no diagonal converges elsewhere either.
The rows and their common limit then form a closed copy of the sequential fan.

Conversely a Fréchet topological group admits no such fan. Translate the rows
so their limits are the successive terms of the first row. A sequence converging
to the original vertex must escape every finite collection of translated rows.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.SequentialGroupFan

open QagtPartQ3

variable {G : Type} [TopologicalSpace G]

private def NoDiagonal (r : ℕ → ℕ → G) (x : G) : Prop :=
  ∀ i k : ℕ → ℕ, Tendsto i atTop atTop → ¬ Tendsto (fun n ↦ r (i n) (k n)) atTop (𝓝 x)

/-- Failing to tend to infinity means returning infinitely often to a single row. -/
private theorem escape (i : ℕ → ℕ) (h : ∀ j, ¬ ∃ᶠ n in atTop, i n = j) :
    Tendsto i atTop atTop := by
  refine tendsto_atTop.2 fun m ↦ ?_
  by_contra hf
  have hf' : ∃ᶠ n in atTop, ∃ j ∈ Iio m, i n = j :=
    (not_eventually.mp hf).mono fun n hn ↦ ⟨i n, lt_of_not_ge hn, rfl⟩
  obtain ⟨j, _, hj⟩ := (frequently_exists_finite (finite_Iio m)).mp hf'
  exact h j hj

variable [Group G] [IsTopologicalGroup G] [T2Space G]

private theorem obstruction [FrechetUrysohnSpace G] (q : G) (r : ℕ → ℕ → G)
    (hr : ∀ i, Tendsto (r i) atTop (𝓝 q)) (hne : ∀ i n, r i n ≠ q) :
    ¬ NoDiagonal r q := by
  let b (i k : ℕ) := r 0 i * q⁻¹ * r i k
  have hb (i : ℕ) : Tendsto (b i) atTop (𝓝 (r 0 i)) := by
    simpa [b, mul_assoc] using (hr i).const_mul (r 0 i * q⁻¹)
  choose N hN using fun i ↦ eventually_atTop.1
    ((hb i).eventually (isClosed_singleton.isOpen_compl.mem_nhds (hne 0 i)))
  let S (i : ℕ) := (fun k ↦ b i (k + N i)) '' univ
  let U := ⋃ i, S i
  have hlim (i : ℕ) : Tendsto (fun k ↦ b i (k + N i)) atTop (𝓝 (r 0 i)) :=
    (hb i).comp (tendsto_add_atTop_nat (N i))
  have hq : q ∈ closure U := by
    refine isClosed_closure.mem_of_tendsto (hr 0) (Eventually.of_forall fun i ↦ ?_)
    exact mem_closure_of_tendsto (hlim i) (Eventually.of_forall fun k ↦
      mem_iUnion.mpr ⟨i, k, mem_univ _, rfl⟩)
  obtain ⟨u, hu, huq⟩ := FrechetUrysohnSpace.closure_subset_seqClosure U hq
  choose i hi using fun n ↦ mem_iUnion.mp (hu n)
  choose k _ hk using hi
  have hit : Tendsto i atTop atTop := by
    refine escape i fun j h ↦ ?_
    have hc := (hlim j).isCompact_insert_range.isClosed
    have hmem := hc.mem_of_frequently_of_tendsto (h.mono fun n hn ↦
      Or.inr (show u n ∈ range (fun k ↦ b j (k + N j)) from ⟨k n, hn ▸ hk n⟩)) huq
    rcases hmem with he | ⟨l, hl⟩
    · exact hne 0 j he.symm
    · exact hN j _ (Nat.le_add_left _ _) hl
  intro bad
  apply bad i (fun n ↦ k n + N (i n)) hit
  have h := (((hr 0).comp hit).mul_const q⁻¹).inv.mul huq
  rw [mul_inv_cancel, inv_one, one_mul] at h
  refine h.congr' (Eventually.of_forall fun n ↦ ?_)
  change (r 0 (i n) * q⁻¹)⁻¹ * u n = _
  rw [← hk n]
  exact inv_mul_cancel_left _ _

local instance : TopologicalSpace (Option (ℕ × ℕ)) := seqFanNatTop

private def tails (f : ℕ → ℕ) : Set (Option (ℕ × ℕ)) :=
  {none} ∪ {x | ∃ i n, f i ≤ n ∧ x = some (i, n)}

private theorem open_tails (f : ℕ → ℕ) : IsOpen (tails f) :=
  isOpen_generateFrom_of_mem (Or.inr ⟨f, rfl⟩)

private theorem spine (i : ℕ) :
    Tendsto (fun k : ℕ ↦ some (i, k)) atTop (𝓝 none) := by
  refine tendsto_nhds_generateFrom_iff.mpr ?_
  rintro _ (⟨p, rfl⟩ | ⟨f, rfl⟩) h
  · cases (show none = some p from h)
  · exact mem_of_superset (Ici_mem_atTop (f i)) fun k hk ↦ Or.inr ⟨i, k, hk, rfl⟩

private theorem fan_obstruction [FrechetUrysohnSpace G] {e : Option (ℕ × ℕ) → G}
    (he : IsEmbedding e) : False := by
  refine obstruction (e none) (fun i k ↦ e (some (i, k)))
    (fun i ↦ (he.continuous.tendsto none).comp (spine i))
    (fun i k h ↦ (by cases he.injective h)) ?_
  intro i k hi h
  have h' : Tendsto (fun n ↦ some (i n, k n)) atTop (𝓝 none) :=
    he.isInducing.tendsto_nhds_iff.mpr h
  choose N hN using fun j ↦ eventually_atTop.1 (hi.eventually (eventually_gt_atTop j))
  let f (j : ℕ) := (Finset.range (N j)).sup k + 1
  obtain ⟨n, hn⟩ := (h'.eventually ((open_tails f).mem_nhds (Or.inl rfl))).exists
  rcases hn with hn | ⟨a, b, hab, hh⟩
  · cases (show some (i n, k n) = none from hn)
  · obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Option.some.inj hh)
    have hn : n < N (i n) := lt_of_not_ge fun hle ↦ (lt_irrefl _ (hN _ n hle))
    exact Nat.not_succ_le_self _ (hab.trans (Finset.le_sup (f := k) (Finset.mem_range.mpr hn)))

omit [T2Space G] in
private theorem bad_rows [SequentialSpace G] (h : ¬ FrechetUrysohnSpace G) :
    ∃ r : ℕ → ℕ → G, (∀ i, Tendsto (r i) atTop (𝓝 1)) ∧
      (∀ i n, r i n ≠ 1) ∧ NoDiagonal r 1 := by
  obtain ⟨A, hA⟩ : ∃ A : Set G, ¬ IsSeqClosed (seqClosure A) := by
    by_contra! ha
    exact h ⟨fun A ↦ closure_minimal subset_seqClosure (isSeqClosed_iff_isClosed.mp (ha A))⟩
  unfold IsSeqClosed at hA
  push Not at hA
  obtain ⟨y, p, hy, hyp, hp⟩ := hA
  have hy' : ∀ᶠ n in atTop, y n ∉ A := by
    by_contra hf
    have hf' : ∃ᶠ n in atTop, y n ∈ A := by simpa using not_eventually.mp hf
    choose f hf hm using frequently_atTop.1 hf'
    exact hp ⟨y ∘ f, hm, hyp.comp (tendsto_atTop_mono hf tendsto_id)⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp hy'
  choose a ha hl using hy
  let r (i k : ℕ) := (y (i + N))⁻¹ * a (i + N) k
  refine ⟨r, fun i ↦ ?_, fun i k he ↦ ?_, fun i k hi ht ↦ ?_⟩
  · simpa [r] using (hl (i + N)).const_mul ((y (i + N))⁻¹)
  · exact hN _ (Nat.le_add_left N i) ((inv_mul_eq_one.mp he).symm ▸ ha (i + N) k)
  · have hlim := (hyp.comp ((tendsto_add_atTop_nat N).comp hi)).mul ht
    rw [mul_one] at hlim
    refine hp ⟨fun n ↦ a (i n + N) (k n), fun n ↦ ha _ _, hlim.congr' ?_⟩
    exact Eventually.of_forall fun n ↦ mul_inv_cancel_left _ _

omit [IsTopologicalGroup G] in
private theorem thin [Countable G] (r : ℕ → ℕ → G) (hr : ∀ i, Tendsto (r i) atTop (𝓝 1))
    (hne : ∀ i n, r i n ≠ 1) (hd : NoDiagonal r 1) :
    ∃ s : ℕ → ℕ → G, (∀ i, Tendsto (s i) atTop (𝓝 1)) ∧
      (∀ i n, s i n ≠ 1) ∧ Injective (uncurry s) ∧ ∀ x, NoDiagonal s x := by
  classical
  obtain ⟨d, hsurj⟩ := exists_surjective_nat G
  obtain ⟨e, hinj⟩ := Countable.exists_injective_nat G
  have sep (j : ℕ) : ∃ V ∈ 𝓝 (1 : G), d j ≠ 1 → Vᶜ ∈ 𝓝 (d j) := by
    by_cases h : d j = 1
    · exact ⟨univ, univ_mem, fun hh ↦ (hh h).elim⟩
    obtain ⟨V, U, hv, hu, hv1, hju, hd⟩ := t2_separation (Ne.symm h)
    exact ⟨V, hv.mem_nhds hv1, fun _ ↦ mem_of_superset (hu.mem_nhds hju) hd.subset_compl_left⟩
  choose V hV hsep using sep
  have step (p : ℕ × ℕ) (b : ℕ) :
      ∃ k ≥ p.2, b < e (r p.1 k) ∧ ∀ j ≤ p.1, r p.1 k ∈ V j := by
    have hsmall : (e ⁻¹' Iic b \ {(1 : G)}).Finite :=
      ((finite_Iic b).preimage hinj.injOn).sdiff
    have hev := (hr p.1).eventually (hsmall.isClosed.isOpen_compl.mem_nhds
      (show (1 : G) ∉ e ⁻¹' Iic b \ {1} from fun h ↦ h.2 rfl))
    have hev' := (hr p.1).eventually ((biInter_mem (finite_Iic p.1)).mpr
      (fun j _ ↦ hV j))
    obtain ⟨k, hk, hk', hk''⟩ := ((eventually_ge_atTop p.2).and (hev.and hev')).exists
    exact ⟨k, hk, lt_of_not_ge fun hle ↦ hk' ⟨hle, hne _ _⟩, fun j hj ↦
      mem_iInter₂.mp hk'' j hj⟩
  choose next hge hgt hmem using step
  let t : ℕ → ℕ := Nat.rec (next (Nat.unpair 0) 0) fun m k ↦
    next (Nat.unpair (m + 1)) (e (r (Nat.unpair m).1 k))
  have hm : StrictMono (fun m ↦ e (r (Nat.unpair m).1 (t m))) :=
    strictMono_nat_of_lt_succ fun m ↦ hgt _ _
  let s (i k : ℕ) := r i (t (Nat.pair i k))
  have ht (i k : ℕ) : k ≤ t (Nat.pair i k) ∧ ∀ j ≤ i, s i k ∈ V j := by
    have h (m : ℕ) : (Nat.unpair m).2 ≤ t m ∧
        ∀ j ≤ (Nat.unpair m).1, r (Nat.unpair m).1 (t m) ∈ V j := by
      cases m <;> exact ⟨hge _ _, hmem _ _⟩
    simpa [s] using h (Nat.pair i k)
  refine ⟨s, fun i ↦ (hr i).comp (tendsto_atTop_mono (fun k ↦ (ht i k).1) tendsto_id),
    fun i k ↦ hne _ _, ?_, ?_⟩
  · rintro ⟨i, k⟩ ⟨j, l⟩ h
    apply Nat.pairEquiv.injective
    change Nat.pair i k = Nat.pair j l
    apply hm.injective
    simp only [Nat.unpair_pair]
    exact congrArg e h
  · intro x i k hi hx
    by_cases h : x = 1
    · subst x
      exact hd i (fun n ↦ t (Nat.pair (i n) (k n))) hi hx
    obtain ⟨j, rfl⟩ := hsurj x
    obtain ⟨n, hn, hn'⟩ := ((hi.eventually (eventually_ge_atTop j)).and
      (hx.eventually (hsep j h))).exists
    exact hn' ((ht _ _).2 j hn)

omit [IsTopologicalGroup G] in
private theorem embed [SequentialSpace G] (s : ℕ → ℕ → G)
    (hs : ∀ i, Tendsto (s i) atTop (𝓝 1)) (hne : ∀ i n, s i n ≠ 1)
    (hinj : Injective (uncurry s)) (hd : ∀ x, NoDiagonal s x) :
    ∃ e : Option (ℕ × ℕ) → G, IsEmbedding e := by
  let e : Option (ℕ × ℕ) → G := fun z ↦ Option.elim z 1 (uncurry s)
  have he : Continuous e := by
    refine continuous_def.2 fun U hu ↦ isOpen_iff_mem_nhds.2 ?_
    rintro (_ | p) hx
    · choose f hf using fun i ↦ eventually_atTop.1 ((hs i).eventually (hu.mem_nhds hx))
      refine mem_of_superset ((open_tails f).mem_nhds (Or.inl rfl)) ?_
      rintro z (rfl | ⟨i, n, hn, rfl⟩)
      · exact hx
      · exact hf i n hn
    · have ho : IsOpen ({some p} : Set (Option (ℕ × ℕ))) :=
        isOpen_generateFrom_of_mem (Or.inl ⟨p, rfl⟩)
      exact mem_of_superset (ho.mem_nhds rfl) (singleton_subset_iff.mpr hx)
  have hi : Injective e := by
    rintro (_ | p) (_ | q) h
    · rfl
    · exact (hne q.1 q.2 h.symm).elim
    · exact (hne p.1 p.2 h).elim
    · exact congrArg some (hinj h)
  refine ⟨e, (IsClosedEmbedding.of_continuous_injective_isClosedMap he hi ?_).isEmbedding⟩
  intro F hF
  refine isSeqClosed_iff_isClosed.mp ?_
  intro u x hu hx
  choose v hv heq using hu
  let p (n : ℕ) := (v n).getD (0, 0)
  by_contra h
  have hrow (j : ℕ) : ¬ ∃ᶠ n in atTop, (p n).1 = j := by
    intro hj
    have hc := (((spine j).isCompact_insert_range.inter_right hF).image he).isClosed
    refine h ?_
    apply image_mono inter_subset_right
    refine hc.mem_of_frequently_of_tendsto (hj.mono fun n hn ↦ ⟨v n, ⟨?_, hv n⟩, heq n⟩) hx
    unfold p at hn
    cases h' : v n with
    | none => exact Or.inl rfl
    | some z =>
      rw [h'] at hn
      exact Or.inr ⟨z.2, by rw [← show z.1 = j from hn]⟩
  have ht := escape (fun n ↦ (p n).1) hrow
  refine hd x (fun n ↦ (p n).1) (fun n ↦ (p n).2) ht (hx.congr' ?_)
  filter_upwards [ht.eventually (eventually_gt_atTop 0)] with n hn
  rw [← heq n]
  unfold p at hn ⊢
  cases hh : v n
  · rw [hh] at hn
    exact (lt_irrefl 0 hn).elim
  · rfl

/-- The two ZFC questions about countable precompact sequential groups
have opposite answers. -/
public theorem op0683_iff_not_op0323 :
    HrusakShibakovPrecompactSeqGroupContainsSeqFanZfc ↔
      ¬ HrusakShibakovCountablePrecompactSeqGroupFrechetZfc := by
  constructor
  · rintro ⟨G, g, t, hc, hp, ht, hs, e, he⟩ h
    let _ := hp.1
    let _ := h G hc ⟨hp, ht⟩ hs
    exact fan_obstruction he
  · intro h
    unfold HrusakShibakovCountablePrecompactSeqGroupFrechetZfc at h
    push Not at h
    obtain ⟨G, g, t, hc, ⟨hp, ht⟩, hs, hbad⟩ := h
    let _ := hp.1
    obtain ⟨r, hr, hne, hd⟩ := bad_rows hbad
    obtain ⟨s, hlim, hsne, hi, hdiag⟩ := thin r hr hne hd
    exact ⟨G, g, t, hc, hp, ht, hs, embed s hlim hsne hi hdiag⟩

end TopologyByExample.OpenProblems.Resolved.SequentialGroupFan
