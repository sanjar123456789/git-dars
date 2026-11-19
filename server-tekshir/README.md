# server-tekshir

Hostlar ro'yxatini (DNS, ping, HTTP) tekshiradigan Bash skript.

## Ishlatish

    bash server-tekshir.sh hostlar.txt

## Natija

    google.com | dns: OK | ping: OK | http: 200
    yoq-domen-123.uz | dns: XATO | ping: XATO | http: 000
    Jami: 2 ta host | ishladi: 1 | xato: 1

## Qanday ishlaydi

- dig +short DNS ni tekshiradi
- ping -c 1 host javob berishini tekshiradi
- curl yakuniy HTTP kodni oladi (http: 000 degani ulanib bo'lmadi)
