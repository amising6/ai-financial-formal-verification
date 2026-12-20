from hypothesis import given, settings
from hypothesis import strategies as st
from bank import transfer


@given(
    sender=st.integers(min_value=0),
    receiver=st.integers(min_value=0),
    data=st.data()
)
@settings(max_examples=1000, deadline=None)
def test_transfer_invariants(sender, receiver, data):

    amount = data.draw(
        st.integers(min_value=0, max_value=sender)
    )

    new_sender, new_receiver = transfer(
        sender, receiver, amount
    )

    assert new_sender + new_receiver == sender + receiver
    assert new_sender + amount == sender
    assert new_receiver == receiver + amount
    assert 0 <= new_sender <= sender
